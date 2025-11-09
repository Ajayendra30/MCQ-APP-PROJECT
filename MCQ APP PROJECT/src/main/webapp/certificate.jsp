<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Certificate - QuizSphere</title>
<link rel="icon" href="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5E6t_-UAilINNhPZ0TZ5oBxODN8HK0GM1jg&s" type="image/png">

<style>
  body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #4facfe, #00f2fe);
    color: white;
    text-align: center;
    margin: 0;
    padding: 50px;
    overflow: hidden;
  }

  .certificate-box {
    background: rgba(255,255,255,0.1);
    border-radius: 20px;
    padding: 50px;
    display: inline-block;
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
    animation: fadeIn 1.5s ease-in-out;
  }

  h1 {
    font-size: 2.5em;
    margin-bottom: 10px;
    color: #fff;
    animation: slideInDown 1s ease-in-out;
  }

  p {
    font-size: 1.2em;
    color: #f8f9fa;
    animation: fadeIn 2s ease-in;
  }

  a.button {
    background: #fff;
    color: #007bff;
    padding: 12px 28px;
    border-radius: 25px;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
  }

  a.button:hover {
    background: #007bff;
    color: #fff;
    transform: scale(1.05);
  }

  @keyframes fadeIn {
    from {opacity: 0; transform: translateY(20px);}
    to {opacity: 1; transform: translateY(0);}
  }

  @keyframes slideInDown {
    from {transform: translateY(-100px); opacity: 0;}
    to {transform: translateY(0); opacity: 1;}
  }

  /* Confetti canvas */
  #confetti-canvas {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    pointer-events: none;
    z-index: 0;
  }
</style>
</head>
<body>

  <canvas id="confetti-canvas"></canvas>

  <div class="certificate-box">
    <h1>🎓 Certificate of Achievement</h1>
    <p>This certifies that <strong>Ajayendra Shekhar</strong> has successfully completed the QuizSphere Program with excellence! 🏅</p>
    <br>
    <a href="swelcome.jsp" class="button">⬅ Back to Dashboard</a>
  </div>

  <script>
    // 🎉 Confetti Animation (vanilla JS)
    const confetti = document.createElement("canvas");
    const ctx = confetti.getContext("2d");
    confetti.width = window.innerWidth;
    confetti.height = window.innerHeight;
    document.body.appendChild(confetti);

    const pieces = [];
    for (let i = 0; i < 150; i++) {
      pieces.push({
        x: Math.random() * confetti.width,
        y: Math.random() * confetti.height - confetti.height,
        w: Math.random() * 10 + 5,
        h: Math.random() * 10 + 5,
        color: `hsl(${Math.random() * 360}, 70%, 60%)`,
        speed: Math.random() * 5 + 2
      });
    }

    function drawConfetti() {
      ctx.clearRect(0, 0, confetti.width, confetti.height);
      for (let piece of pieces) {
        ctx.fillStyle = piece.color;
        ctx.fillRect(piece.x, piece.y, piece.w, piece.h);
        piece.y += piece.speed;
        if (piece.y > confetti.height) piece.y = -10;
      }
      requestAnimationFrame(drawConfetti);
    }
    drawConfetti();
  </script>
</body>
</html>
