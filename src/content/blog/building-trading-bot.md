---
title: "Building a Crypto Trading Bot with Python & CCXT"
description: "Learn how to build an automated cryptocurrency trading bot from scratch using Python, CCXT, and TradingView signals."
date: 2026-01-15
category: tutorial
tags: ["python", "cryptocurrency", "trading", "ccxt", "automation"]
image: "from-green-400 to-blue-500"
---

# Building a Crypto Trading Bot with Python & CCXT

In this tutorial, I'll walk you through building a fully automated cryptocurrency trading bot using Python, CCXT library, and TradingView webhook signals.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Setting Up the Environment](#setting-up-the-environment)
3. [Understanding CCXT](#understanding-ccxt)
4. [Creating the Trading Bot](#creating-the-trading-bot)
5. [Integrating TradingView Signals](#integrating-tradingview-signals)
6. [Risk Management](#risk-management)
7. [Testing and Deployment](#testing-and-deployment)
8. [Conclusion](#conclusion)

## Prerequisites

Before we begin, ensure you have:

- Python 3.8 or higher
- Basic knowledge of Python programming
- Accounts on cryptocurrency exchanges (we'll use Binance as example)
- TradingView account (for webhook signals)

## Setting Up the Environment

First, create a new directory for your project:

```bash
mkdir crypto-trading-bot
cd crypto-trading-bot
```

Create and activate a virtual environment:

```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

Install the required dependencies:

```bash
pip install ccxt python-dotenv flask requests
```

## Understanding CCXT

CCXT is a cryptocurrency trading library that provides a unified API for connecting to multiple cryptocurrency exchanges. It supports over 100 exchanges including Binance, Coinbase Pro, Kraken, and more.

Key features of CCXT:

- Unified API across exchanges
- Support for spot and futures trading
- WebSocket support for real-time data
- Built-in rate limiting
- Comprehensive order management

## Creating the Trading Bot

### Project Structure

```
crypto-trading-bot/
├── config.py           # Configuration settings
├── exchange.py         # Exchange connection
├── strategy.py         # Trading strategy
├── signals.py          # Signal handling
├── app.py             # Flask app for webhooks
├── .env               # API keys (not in git!)
└── requirements.txt   # Dependencies
```

### Configuration File

Create `config.py`:

```python
import os
from dotenv import load_dotenv

load_dotenv()

class Config:
    # Exchange API Credentials
    EXCHANGE_ID = os.getenv('EXCHANGE_ID', 'binance')
    API_KEY = os.getenv('API_KEY')
    API_SECRET = os.getenv('API_SECRET')

    # Trading Settings
    DEFAULT_SYMBOL = 'BTC/USDT'
    DEFAULT_AMOUNT = 0.001  # BTC amount to trade
    LEVERAGE = 1  # 1x for spot trading

    # Risk Management
    MAX_POSITION_SIZE = 100  # USDT
    STOP_LOSS_PERCENTAGE = 2  # 2%
    TAKE_PROFIT_PERCENTAGE = 4  # 4%

    # Flask Settings
    PORT = 5000
    WEBHOOK_SECRET = os.getenv('WEBHOOK_SECRET')
```

### Exchange Connection

Create `exchange.py`:

```python
import ccxt
from config import Config

class Exchange:
    def __init__(self):
        self.exchange = ccxt.binance({
            'apiKey': Config.API_KEY,
            'secret': Config.API_SECRET,
            'enableRateLimit': True,
        })

    def get_balance(self):
        """Get account balance"""
        return self.exchange.fetch_balance()

    def get_ticker(self, symbol):
        """Get current price for a symbol"""
        return self.exchange.fetch_ticker(symbol)

    def create_market_order(self, symbol, side, amount):
        """Create a market order"""
        order = self.exchange.create_market_order(
            symbol=symbol,
            side=side,
            amount=amount
        )
        return order

    def get_order(self, order_id, symbol):
        """Get order details"""
        return self.exchange.fetch_order(order_id, symbol)

    def get_open_orders(self, symbol=None):
        """Get open orders"""
        return self.exchange.fetch_open_orders(symbol)

    def cancel_order(self, order_id, symbol):
        """Cancel an order"""
        return self.exchange.cancel_order(order_id, symbol)

    def close_position(self, symbol):
        """Close all positions for a symbol"""
        positions = self.get_open_orders(symbol)
        for position in positions:
            self.cancel_order(position['id'], symbol)
```

### Signal Handling

Create `signals.py`:

```python
from flask import request, abort
from config import Config

class SignalHandler:
    @staticmethod
    def validate_webhook():
        """Validate incoming webhook from TradingView"""
        secret = request.headers.get('X-Secret')
        if secret != Config.WEBHOOK_SECRET:
            abort(403, 'Invalid webhook secret')

    @staticmethod
    def parse_signal():
        """Parse TradingView webhook signal"""
        data = request.get_json()

        signal = {
            'symbol': data.get('symbol', Config.DEFAULT_SYMBOL),
            'action': data.get('action', 'hold'),
            'price': float(data.get('price', 0)),
            'amount': float(data.get('amount', Config.DEFAULT_AMOUNT)),
            'timestamp': data.get('timestamp')
        }

        return signal

    @staticmethod
    def execute_signal(exchange, signal):
        """Execute trading signal"""
        symbol = signal['symbol']
        action = signal['action']
        amount = signal['amount']

        if action == 'buy':
            order = exchange.create_market_order(symbol, 'buy', amount)
            print(f"Buy order placed: {order}")
        elif action == 'sell':
            order = exchange.create_market_order(symbol, 'sell', amount)
            print(f"Sell order placed: {order}")
        elif action == 'close':
            exchange.close_position(symbol)
            print(f"Closed position for {symbol}")
        else:
            print(f"Unknown action: {action}")

        return True
```

### Flask Webhook App

Create `app.py`:

```python
from flask import Flask, request
from exchange import Exchange
from signals import SignalHandler
from config import Config

app = Flask(__name__)
exchange = Exchange()

@app.route('/webhook', methods=['POST'])
def webhook():
    SignalHandler.validate_webhook()
    signal = SignalHandler.parse_signal()
    SignalHandler.execute_signal(exchange, signal)
    return {'status': 'success'}, 200

@app.route('/balance', methods=['GET'])
def balance():
    balance = exchange.get_balance()
    return balance, 200

@app.route('/price/<symbol>', methods=['GET'])
def price(symbol):
    ticker = exchange.get_ticker(symbol)
    return {
        'symbol': symbol,
        'price': ticker['last'],
        'change': ticker['change']
    }, 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=Config.PORT, debug=True)
```

## Integrating TradingView Signals

### TradingView Alert Setup

1. Create your trading strategy in TradingView Pine Script:

```pinescript
//@version=5
strategy("Crypto Bot Strategy", overlay=true)

// Strategy Parameters
longCondition = ta.crossover(ta.sma(close, 14), ta.sma(close, 28))
shortCondition = ta.crossunder(ta.sma(close, 14), ta.sma(close, 28))

if (longCondition)
    strategy.entry("Long", strategy.long)

if (shortCondition)
    strategy.entry("Short", strategy.short)
```

2. Create an alert with the following webhook payload:

```json
{
  "symbol": "{{ticker}}",
  "action": "{{strategy.order.action}}",
  "price": "{{close}}",
  "amount": "0.001",
  "timestamp": "{{time}}"
}
```

3. Set the webhook URL to:
   ```
   http://your-server-ip:5000/webhook
   ```

4. Add the secret header:
   - Header name: `X-Secret`
   - Header value: `your-webhook-secret`

## Risk Management

Risk management is crucial for successful trading. Here are some key principles:

### 1. Position Sizing

Never risk more than 1-2% of your capital on a single trade:

```python
def calculate_position_size(capital, risk_percentage):
    max_risk = capital * (risk_percentage / 100)
    return max_risk
```

### 2. Stop Loss and Take Profit

Always set stop loss and take profit levels:

```python
def place_order_with_sl_tp(exchange, symbol, side, amount, entry_price):
    stop_loss = entry_price * (1 - Config.STOP_LOSS_PERCENTAGE / 100)
    take_profit = entry_price * (1 + Config.TAKE_PROFIT_PERCENTAGE / 100)

    # Place stop loss order
    if side == 'buy':
        exchange.create_order(symbol, 'stop_loss', 'sell', amount, None, stop_loss)
    else:
        exchange.create_order(symbol, 'stop_loss', 'buy', amount, None, stop_loss)

    # Place take profit order
    if side == 'buy':
        exchange.create_order(symbol, 'limit', 'sell', amount, take_profit)
    else:
        exchange.create_order(symbol, 'limit', 'buy', amount, take_profit)
```

### 3. Diversification

Don't put all your capital in one asset. Diversify across multiple cryptocurrencies.

## Testing and Deployment

### Local Testing

Test your bot with paper trading first:

1. Use CCXT's sandbox mode:
```python
exchange = ccxt.binance({
    'apiKey': API_KEY,
    'secret': API_SECRET,
    'enableRateLimit': True,
    'sandbox': True  # Enable sandbox mode
})
```

2. Test with small amounts first.

### Deployment

Deploy to a cloud server with these options:

1. **Heroku**: Easy deployment, free tier available
2. **DigitalOcean**: VPS, full control
3. **AWS/GCP**: Enterprise-grade infrastructure

Example systemd service for continuous running:

```ini
[Unit]
Description=Crypto Trading Bot
After=network.target

[Service]
Type=simple
User=your-user
WorkingDirectory=/path/to/crypto-trading-bot
ExecStart=/path/to/crypto-trading-bot/venv/bin/python app.py
Restart=always

[Install]
WantedBy=multi-user.target
```

## Conclusion

Congratulations! You've built a basic cryptocurrency trading bot. Here's what we covered:

- ✅ Setting up the development environment
- ✅ Understanding and using CCXT library
- ✅ Creating a Flask webhook server
- ✅ Integrating TradingView signals
- ✅ Implementing risk management

### Next Steps

To improve your bot:

1. Add more sophisticated trading strategies
2. Implement backtesting
3. Add machine learning for predictions
4. Create a dashboard for monitoring
5. Add notification system (Telegram, Discord)

### Safety Tips

- Never share your API keys
- Use IP whitelisting on exchange
- Start with paper trading
- Use 2FA on all exchange accounts
- Keep your bot updated with security patches

### Resources

- [CCXT Documentation](https://docs.ccxt.com/)
- [TradingView Pine Script](https://www.tradingview.com/pine-script-docs/)
- [Binance API Documentation](https://binance-docs.github.io/apidocs/)

Happy trading! 🚀
