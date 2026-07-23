<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Malnad Resorts</title>
    <style>
        body { margin: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f6fb; color: #1a2238; }
        .navbar { display: flex; justify-content: space-between; align-items: center; padding: 20px 40px; background: #0f2147; color: white; }
        .nav-brand { display: flex; align-items: center; gap: 14px; font-size: 1.15rem; font-weight: 700; }
        .nav-brand span { font-size: 1.05rem; color: #f5c154; }
        .nav-menu { display: flex; gap: 22px; }
        .nav-menu a { color: white; text-decoration: none; font-size: 0.95rem; }
        .nav-contact { display: flex; align-items: center; gap: 20px; }
        .button-primary { background: #d8ac4d; color: #0f2147; border: none; padding: 12px 24px; border-radius: 6px; font-weight: 700; cursor: pointer; }
        .hero { position: relative; background-image: linear-gradient(to right, rgba(15,33,71,0.82), rgba(15,33,71,0.18)), url('https://images.unsplash.com/photo-1501117716987-c8e3ca6dc7f7?auto=format&fit=crop&w=1500&q=80'); background-size: cover; background-position: center; color: white; min-height: 660px; display: flex; align-items: center; }
        .hero-content { max-width: 620px; padding: 100px 40px 40px; }
        .hero-label { letter-spacing: 2px; color: #e6c875; font-size: 0.85rem; margin-bottom: 16px; }
        .hero-title { font-size: clamp(2.8rem, 4vw, 4.5rem); line-height: 1.05; margin: 0 0 20px; }
        .hero-text { max-width: 520px; line-height: 1.8; font-size: 1rem; margin-bottom: 26px; color: #e8e8ed; }
        .hero-actions { display: flex; gap: 16px; align-items: center; }
        .hero-actions .button-secondary { background: rgba(255,255,255,0.15); color: white; border: 1px solid rgba(255,255,255,0.35); }
        .search-card { position: absolute; left: 50%; bottom: -45px; transform: translateX(-50%); width: calc(100% - 120px); max-width: 1100px; background: white; border-radius: 18px; box-shadow: 0 24px 80px rgba(15,33,71,0.16); padding: 26px 36px; display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 16px; }
        .search-item { display: flex; flex-direction: column; gap: 10px; }
        .search-item label { color: #67748b; font-size: 0.9rem; font-weight: 600; }
        .search-item input, .search-item select { border: 1px solid #d8dbe6; border-radius: 12px; padding: 14px 16px; font-size: 0.95rem; }
        .search-item .search-button { grid-column: span 1; align-self: end; justify-self: stretch; }
        .section { padding: 120px 40px 40px; }
        .section-heading { text-align: center; margin-bottom: 36px; }
        .section-heading h2 { margin: 0; font-size: 2.4rem; }
        .section-heading p { color: #6c778b; margin: 10px auto 0; max-width: 640px; }
        .cards { display: grid; gap: 24px; grid-template-columns: repeat(3, minmax(0, 1fr)); }
        .room-card { background: white; border-radius: 22px; overflow: hidden; box-shadow: 0 14px 40px rgba(15,33,71,0.08); }
        .room-card img { width: 100%; height: 240px; object-fit: cover; }
        .room-body { padding: 24px; display: flex; flex-direction: column; gap: 16px; }
        .room-body h3 { margin: 0; font-size: 1.4rem; }
        .room-body p { margin: 0; color: #6c778b; line-height: 1.7; }
        .room-meta { display: flex; justify-content: space-between; align-items: center; }
        .room-price { font-size: 1.1rem; font-weight: 700; }
        .room-button { border: 1px solid #d8dbe6; background: white; border-radius: 12px; padding: 10px 18px; color: #0f2147; cursor: pointer; }
        .features { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 20px; margin-top: 40px; }
        .feature-card { background: white; border-radius: 18px; padding: 22px; display: flex; align-items: center; gap: 16px; box-shadow: 0 12px 30px rgba(15,33,71,0.05); }
        .feature-icon { width: 50px; height: 50px; border-radius: 16px; background: #fdf3e7; display: grid; place-items: center; color: #d8ac4d; font-size: 1.3rem; }
        .feature-info h4 { margin: 0 0 8px; font-size: 1rem; }
        .feature-info p { margin: 0; color: #6c778b; font-size: 0.95rem; }
        .message-banner { margin: 20px 40px 0; padding: 16px 24px; background: #fef8e8; border-left: 4px solid #d8ac4d; color: #4e4e4e; border-radius: 12px; }
        .booking-table { width: 100%; border-collapse: collapse; margin-top: 24px; }
        .booking-table th, .booking-table td { padding: 16px; border-bottom: 1px solid #e4e8f2; }
        .booking-table th { text-align: left; color: #4b5563; font-weight: 700; }
        .booking-table td { color: #334155; }
    </style>
</head>
<body>
    <header class="navbar">
        <div class="nav-brand">
            <span>🏨</span>
            <div>
                <div>Malnad Resorts</div>
                <small style="color:#9fb3d5;">A luxury stay destination</small>
            </div>
        </div>
        <nav class="nav-menu">
            <a href="#home">Home</a>
            <a href="#rooms">Rooms</a>
            <a href="#about">About Us</a>
            <a href="#services">Services</a>
            <a href="#gallery">Gallery</a>
            <a href="#contact">Contact</a>
        </nav>
        <div class="nav-contact">
            <button class="button-primary">Book Now</button>
        </div>
    </header>

    <section class="hero" id="home">
        <div class="hero-content">
            <div class="hero-label">WELCOME TO MALNAD RESORTS</div>
            <h1 class="hero-title">Luxury and Comfort Redefined</h1>
            <p class="hero-text">Experience world-class hospitality and unforgettable moments with Malnad Resorts.</p>
            <div class="hero-actions">
                <button class="button-primary">Explore Rooms</button>
                <button class="button-secondary">Learn More</button>
            </div>
        </div>
        <div class="search-card">
            <div class="search-item">
                <label>Check-in</label>
                <input type="date" value="2026-05-25" />
            </div>
            <div class="search-item">
                <label>Check-out</label>
                <input type="date" value="2026-05-26" />
            </div>
            <div class="search-item">
                <label>Guests</label>
                <select><option>2 Guests</option></select>
            </div>
            <div class="search-item search-button">
                <button class="button-primary" style="width:100%;">Check Availability</button>
            </div>
        </div>
    </section>

    <section class="section" id="rooms">
        <div class="section-heading">
            <h2>Our Popular Rooms</h2>
            <p>Discover a curated selection of rooms designed for comfort, luxury, and beautiful memories.</p>
        </div>
        <div class="cards">
            <div class="room-card">
                <img src="https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=1200&q=80" alt="Deluxe Room" />
                <div class="room-body">
                    <h3>Deluxe Room</h3>
                    <p>Spacious room with modern amenities and city view.</p>
                    <div class="room-meta">
                        <span class="room-price">₹3,499 / night</span>
                        <button class="room-button">View Details</button>
                    </div>
                </div>
            </div>
            <div class="room-card">
                <img src="https://images.unsplash.com/photo-1512917774080-9991f1c4c750?auto=format&fit=crop&w=1200&q=80" alt="Executive Room" />
                <div class="room-body">
                    <h3>Executive Room</h3>
                    <p>Elegant room with premium facilities and extra comfort.</p>
                    <div class="room-meta">
                        <span class="room-price">₹4,999 / night</span>
                        <button class="room-button">View Details</button>
                    </div>
                </div>
            </div>
            <div class="room-card">
                <img src="https://images.unsplash.com/photo-1522706604291-2d3dd0e36387?auto=format&fit=crop&w=1200&q=80" alt="Suite Room" />
                <div class="room-body">
                    <h3>Suite Room</h3>
                    <p>Luxury suite with separate living area and exclusive services.</p>
                    <div class="room-meta">
                        <span class="room-price">₹7,999 / night</span>
                        <button class="room-button">View Details</button>
                    </div>
                </div>
            </div>
        </div>

        <div class="features">
            <div class="feature-card">
                <div class="feature-icon">🛏️</div>
                <div class="feature-info">
                    <h4>Luxurious Rooms</h4>
                    <p>Well-furnished rooms with top-class amenities.</p>
                </div>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🍽️</div>
                <div class="feature-info">
                    <h4>Fine Dining</h4>
                    <p>Multi-cuisine restaurants with delicious dishes.</p>
                </div>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🕒</div>
                <div class="feature-info">
                    <h4>24/7 Service</h4>
                    <p>Round the clock room service for your comfort.</p>
                </div>
            </div>
            <div class="feature-card">
                <div class="feature-icon">📶</div>
                <div class="feature-info">
                    <h4>Free Wi-Fi</h4>
                    <p>High-speed internet access throughout the hotel.</p>
                </div>
            </div>
        </div>
    </section>

</body>
</html>
