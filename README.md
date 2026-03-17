# 🚀 TechVentures Blog

A clean, fast, and minimalist personal tech blog built with Python HTTP Server and vanilla JavaScript. No complex frameworks needed - just pure, efficient web development.

![Python](https://img.shields.io/badge/Python-3.x-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

---

## ✨ Features

- 🚀 **Fast & Lightweight** - Pure Python HTTP server
- 🎨 **Clean Design** - Modern, minimalist CSS styling
- 📝 **Dynamic Posts** - Easily add blog posts in HTML format
- 📱 **Responsive** - Mobile-friendly design
- 🔧 **Easy to Deploy** - Works on any machine with Python
- 📦 **No Dependencies** - No npm, no node_modules, just Python!

---

## 📂 Project Structure

```
tech-blog/
├── server.py              # Python HTTP server
├── launch.sh              # Server startup script
├── index.html             # Homepage
├── styles.css             # Styling
├── script.js              # Interactive JavaScript
├── about.html             # About page
├── reviews.html           # Reviews page
├── tutorials.html         # Tutorials page
├── personal.html          # Personal blog page
└── posts/                 # Blog posts directory
    ├── astro-guide.html
    └── building-trading-bot.html
```

---

## 🚀 Quick Start

### Prerequisites
- Python 3.x installed

### Option 1: Start Server (Port 8080)
```bash
python3 server.py
```

### Option 2: Start Server (Port 8000)
```bash
python3 server.py --port 8000
```

### Option 3: Using Launch Script
```bash
chmod +x launch.sh
./launch.sh
```

### Access Your Blog
Open your browser and go to:
- `http://localhost:8080` (default)
- `http://localhost:8000` (if using port 8000)

---

## 📝 How to Write a New Blog Post

### Step 1: Create Post HTML File

Create a new HTML file in the `posts/` directory:

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Post Title - TechVentures</title>
    <link rel="stylesheet" href="../styles.css">
</head>
<body>
    <div class="container">
        <header>
            <a href="../index.html" class="logo">← Back to Home</a>
        </header>
        
        <article class="post">
            <h1>Your Post Title</h1>
            <div class="meta">
                <span class="date">January 1, 2024</span>
                <span class="category">Tutorial</span>
            </div>
            
            <div class="content">
                <!-- Your blog content here -->
                <p>Start writing your amazing content...</p>
                
                <h2>Subheading Example</h2>
                <p>Add more content...</p>
                
                <pre><code>// Code example
function hello() {
    console.log("Hello, World!");
}
</code></pre>
            </div>
        </article>
    </div>
    
    <script src="../script.js"></script>
</body>
</html>
```

### Step 2: Add Post Link to Homepage

Open `index.html` and add your post to the **relevant section**:

#### For Tutorials:
```html
<div class="card">
    <h3>Your Post Title</h3>
    <p>Brief description of your post...</p>
    <a href="posts/your-post.html" class="btn">Read More →</a>
</div>
```

#### For Personal Blog:
```html
<div class="card">
    <h3>Your Post Title</h3>
    <p>Brief description of your post...</p>
    <a href="posts/your-post.html" class="btn">Read More →</a>
</div>
```

#### For Reviews:
```html
<div class="card">
    <h3>Your Post Title</h3>
    <p>Brief description of your post...</p>
    <a href="posts/your-post.html" class="btn">Read More →</a>
</div>
```

### Step 3: That's It!

Restart the server (if running) and your new post will be live!

```bash
# Stop server (Ctrl+C)
# Start server again
python3 server.py
```

---

## 📝 Post Templates

### Tutorial Post Template
```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tutorial Title - TechVentures</title>
    <link rel="stylesheet" href="../styles.css">
</head>
<body>
    <div class="container">
        <header>
            <a href="../index.html" class="logo">← Back to Home</a>
        </header>
        
        <article class="post">
            <h1>Tutorial Title</h1>
            <div class="meta">
                <span class="date">January 1, 2024</span>
                <span class="category">Tutorial</span>
                <span class="time">15 min read</span>
            </div>
            
            <div class="content">
                <h2>Introduction</h2>
                <p>What this tutorial covers...</p>
                
                <h2>Prerequisites</h2>
                <ul>
                    <li>Requirement 1</li>
                    <li>Requirement 2</li>
                </ul>
                
                <h2>Step 1: Getting Started</h2>
                <p>Detailed instructions...</p>
                
                <pre><code>// Code example
npm install package
</code></pre>
                
                <h2>Conclusion</h2>
                <p>Summary of what was learned...</p>
            </div>
        </article>
    </div>
</body>
</html>
```

### Personal Blog Post Template
```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Post Title - TechVentures</title>
    <link rel="stylesheet" href="../styles.css">
</head>
<body>
    <div class="container">
        <header>
            <a href="../index.html" class="logo">← Back to Home</a>
        </header>
        
        <article class="post">
            <h1>Post Title</h1>
            <div class="meta">
                <span class="date">January 1, 2024</span>
                <span class="category">Personal</span>
            </div>
            
            <div class="content">
                <p>Your personal story or thoughts...</p>
                
                <h2>Section Heading</h2>
                <p>More content...</p>
            </div>
        </article>
    </div>
</body>
</html>
```

---

## 🎨 Customization

### Change Colors

Open `styles.css` and modify the color variables:

```css
:root {
    --primary-color: #3498db;
    --secondary-color: #2c3e50;
    --accent-color: #e74c3c;
    /* Add your custom colors */
}
```

### Add New Pages

1. Create new HTML file (e.g., `contact.html`)
2. Link it in the navigation in `index.html`
3. Apply the same styling with `<link rel="stylesheet" href="styles.css">`

---

## 🚀 Deployment

### Deploy to GCP Compute Engine

1. **Upload files to server:**
```bash
gcloud compute scp --recurse tech-blog/* your-instance:~/tech-blog/
```

2. **SSH into server:**
```bash
gcloud compute ssh your-instance
```

3. **Start server:**
```bash
cd ~/tech-blog
nohup python3 server.py > server.log 2>&1 &
```

4. **Enable firewall rule:**
```bash
gcloud compute firewall-rules create techventures-blog \
  --allow=tcp:8080 \
  --source-ranges=0.0.0.0/0 \
  --description="Allow TechVentures blog on port 8080"
```

5. **Access your blog:**
```
http://YOUR_INSTANCE_PUBLIC_IP:8080
```

### Auto-Restart with systemd

Create a systemd service file:

```bash
sudo nano /etc/systemd/system/tech-blog.service
```

Add this content:
```ini
[Unit]
Description=TechVentures Blog Server
After=network.target

[Service]
Type=simple
User=your-username
WorkingDirectory=/home/your-username/tech-blog
ExecStart=/usr/bin/python3 /home/your-username/tech-blog/server.py
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

Enable and start the service:
```bash
sudo systemctl enable tech-blog
sudo systemctl start tech-blog
sudo systemctl status tech-blog
```

---

## 📊 Server Options

The `server.py` file accepts command-line arguments:

```bash
# Default (port 8080)
python3 server.py

# Custom port
python3 server.py --port 8000

# Custom host (default is 0.0.0.0)
python3 server.py --host 127.0.0.1 --port 8000

# Both host and port
python3 server.py --host 0.0.0.0 --port 3000
```

---

## 🔧 Troubleshooting

### Port Already in Use
```bash
# Find process using the port
sudo lsof -i :8080

# Kill the process
sudo kill -9 <PID>
```

### Server Not Starting
```bash
# Check for errors
python3 server.py

# Check logs if using systemd
sudo journalctl -u tech-blog -f
```

### Files Not Loading
- Make sure all files are in the correct directory
- Check file permissions: `chmod 644 *.html *.css *.js`
- Verify paths in HTML files (use relative paths)

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

## 🤝 Contributing

This is a personal blog, but feel free to fork and customize for your own use!

---

## 👤 Author

**Ariz** - Software Engineer
- GitHub: [@arizmuajianisan](https://github.com/arizmuajianisan)

---

## 📧 Contact

Feel free to reach out for questions or suggestions!

---

## 🙏 Acknowledgments

- Built with pure Python and vanilla JavaScript
- No frameworks, no bloat - just clean code
- Inspired by minimalist web design

---

**Happy blogging! 🚀📝**
