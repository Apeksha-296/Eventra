<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.User" %>
<% User signedInUser = (User) session.getAttribute("user"); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Eventra | Advanced Event Management</title>
    <link rel="preconnect" href="https://images.unsplash.com">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/eventra.css">
</head>
<body>
    <header class="site-header">
        <nav class="nav-shell" aria-label="Primary navigation">
            <a class="brand" href="#home">
                <span class="brand-mark">E</span>
                <span>Eventra</span>
            </a>
            <button class="nav-toggle" type="button" aria-label="Toggle navigation" aria-expanded="false">Menu</button>
            <div class="nav-links">
                <a href="#home">Home</a>
                <a href="#events">Events</a>
                <a href="#register">Register</a>
                <a href="#analytics">Analytics</a>
                <a href="#contact">Contact</a>
                <% if (signedInUser == null) { %>
                <a href="${pageContext.request.contextPath}/login?role=GENERAL_USER">User login</a>
                <a href="${pageContext.request.contextPath}/login?role=ORGANIZER">Organiser login</a>
                <% } else { %>
                <a href="${pageContext.request.contextPath}/<%= signedInUser.isOrganizer() ? "organizer-dashboard" : "dashboard" %>">Dashboard</a>
                <% } %>
            </div>
        </nav>
    </header>

    <main>
        <section id="home" class="hero">
            <div class="hero-media" aria-hidden="true"></div>
            <div class="hero-overlay"></div>
            <div class="hero-content reveal">
                <p class="eyebrow">Concerts. Weddings. Festivals. Corporate Experiences.</p>
                <h1>Eventra</h1>
                <p class="hero-copy">
                    A colorful Java mini-project for planning events, managing registrations,
                    tracking revenue, and personalizing menus for unforgettable celebrations.
                </p>
                <div class="hero-actions">
                    <a class="btn primary" href="#events">Explore Events</a>
                    <a class="btn glass" href="#register">Book Now</a>
                </div>
            </div>
            <div class="hero-stats reveal">
                <article>
                    <strong>10</strong>
                    <span>Featured events</span>
                </article>
                <article>
                    <strong>1.8K</strong>
                    <span>Dummy attendees</span>
                </article>
                <article>
                    <strong>Rs.9.4L</strong>
                    <span>Projected revenue</span>
                </article>
            </div>
        </section>

        <section class="experience-band">
            <div class="section-heading reveal">
                <p class="eyebrow">Experience flow</p>
                <h2>Everything a host needs in one vibrant workspace</h2>
            </div>
            <div class="feature-grid">
                <article class="feature-card reveal">
                    <span class="feature-icon">Go</span>
                    <h3>Smart Event Listing</h3>
                    <p>Show dates, venues, pricing, and registration calls-to-action with clean event cards.</p>
                </article>
                <article class="feature-card reveal">
                    <span class="feature-icon">Pay</span>
                    <h3>Payment Ready</h3>
                    <p>Collect preferred payment mode details for demo workflows like UPI, card, wallet, or cash.</p>
                </article>
                <article class="feature-card reveal">
                    <span class="feature-icon">Menu</span>
                    <h3>Host Menu Studio</h3>
                    <p>Customize cuisines, catering styles, dietary needs, and special notes for each event.</p>
                </article>
            </div>
        </section>

        <section id="events" class="events-section">
            <div class="section-heading reveal">
                <p class="eyebrow">Featured calendar</p>
                <h2>Choose from 10 dummy Eventra experiences</h2>
            </div>
            <div class="events-grid">
                <article class="event-card reveal" style="--photo:url('https://images.unsplash.com/photo-1540575467063-178a50c2df87?auto=format&fit=crop&w=900&q=80')">
                    <div class="event-photo"></div>
                    <div class="event-body">
                        <h3>Tech Conference 2026</h3>
                        <p>15 Jan 2026 - Bengaluru Convention Centre</p>
                        <div><span>Rs.1,999</span><a href="#register" data-event="Tech Conference 2026">Register</a></div>
                    </div>
                </article>
                <article class="event-card reveal" style="--photo:url('https://images.unsplash.com/photo-1519741497674-611481863552?auto=format&fit=crop&w=900&q=80')">
                    <div class="event-photo"></div>
                    <div class="event-body">
                        <h3>Wedding Celebration</h3>
                        <p>10 Feb 2026 - Royal Orchid Lawns</p>
                        <div><span>Rs.4,999</span><a href="#register" data-event="Wedding Celebration">Register</a></div>
                    </div>
                </article>
                <article class="event-card reveal" style="--photo:url('https://images.unsplash.com/photo-1556761175-b413da4baf72?auto=format&fit=crop&w=900&q=80')">
                    <div class="event-photo"></div>
                    <div class="event-body">
                        <h3>Startup Pitch Fest</h3>
                        <p>21 Mar 2026 - T-Hub Innovation Hall</p>
                        <div><span>Rs.799</span><a href="#register" data-event="Startup Pitch Fest">Register</a></div>
                    </div>
                </article>
                <article class="event-card reveal" style="--photo:url('https://images.unsplash.com/photo-1501386761578-eac5c94b800a?auto=format&fit=crop&w=900&q=80')">
                    <div class="event-photo"></div>
                    <div class="event-body">
                        <h3>Music Concert</h3>
                        <p>08 Apr 2026 - Phoenix Arena</p>
                        <div><span>Rs.2,499</span><a href="#register" data-event="Music Concert">Register</a></div>
                    </div>
                </article>
                <article class="event-card reveal" style="--photo:url('https://images.unsplash.com/photo-1523580494863-6f3031224c94?auto=format&fit=crop&w=900&q=80')">
                    <div class="event-photo"></div>
                    <div class="event-body">
                        <h3>College Cultural Fest</h3>
                        <p>19 May 2026 - Starlight University</p>
                        <div><span>Rs.299</span><a href="#register" data-event="College Cultural Fest">Register</a></div>
                    </div>
                </article>
                <article class="event-card reveal" style="--photo:url('https://images.unsplash.com/photo-1464349095431-e9a21285b5f3?auto=format&fit=crop&w=900&q=80')">
                    <div class="event-photo"></div>
                    <div class="event-body">
                        <h3>Birthday Bash</h3>
                        <p>24 Jun 2026 - Confetti Banquet</p>
                        <div><span>Rs.1,299</span><a href="#register" data-event="Birthday Bash">Register</a></div>
                    </div>
                </article>
                <article class="event-card reveal" style="--photo:url('https://images.unsplash.com/photo-1531058020387-3be344556be6?auto=format&fit=crop&w=900&q=80')">
                    <div class="event-photo"></div>
                    <div class="event-body">
                        <h3>Art Exhibition</h3>
                        <p>12 Jul 2026 - Kala Gallery</p>
                        <div><span>Rs.499</span><a href="#register" data-event="Art Exhibition">Register</a></div>
                    </div>
                </article>
                <article class="event-card reveal" style="--photo:url('https://images.unsplash.com/photo-1414235077428-338989a2e8c0?auto=format&fit=crop&w=900&q=80')">
                    <div class="event-photo"></div>
                    <div class="event-body">
                        <h3>Food Carnival</h3>
                        <p>05 Aug 2026 - Urban Food Street</p>
                        <div><span>Rs.699</span><a href="#register" data-event="Food Carnival">Register</a></div>
                    </div>
                </article>
                <article class="event-card reveal" style="--photo:url('https://images.unsplash.com/photo-1461896836934-ffe607ba8211?auto=format&fit=crop&w=900&q=80')">
                    <div class="event-photo"></div>
                    <div class="event-body">
                        <h3>Sports Tournament</h3>
                        <p>17 Sep 2026 - City Sports Complex</p>
                        <div><span>Rs.899</span><a href="#register" data-event="Sports Tournament">Register</a></div>
                    </div>
                </article>
                <article class="event-card reveal" style="--photo:url('https://images.unsplash.com/photo-1519671482749-fd09be7ccebf?auto=format&fit=crop&w=900&q=80')">
                    <div class="event-photo"></div>
                    <div class="event-body">
                        <h3>New Year Celebration</h3>
                        <p>31 Dec 2026 - Skyline Grounds</p>
                        <div><span>Rs.3,999</span><a href="#register" data-event="New Year Celebration">Register</a></div>
                    </div>
                </article>
            </div>
        </section>

        <section id="register" class="registration-section">
            <div class="form-panel reveal">
                <div>
                    <p class="eyebrow">Fast registration</p>
                    <h2>Reserve your Eventra pass</h2>
                    <p>Pick an event, choose your payment preference, and submit a demo registration through a Java servlet.</p>
                </div>
                <% if (signedInUser == null || signedInUser.isOrganizer()) { %>
                <p><a class="btn primary" href="${pageContext.request.contextPath}/login?role=GENERAL_USER">Sign in as a general user to register</a></p>
                <% } else { %>
                <form action="${pageContext.request.contextPath}/event-register" method="post" class="event-form">
                    <p>Registering as <strong><%= util.Html.escape(signedInUser.getName()) %></strong> (<%= util.Html.escape(signedInUser.getEmail()) %>)</p>
                    <label>Event selection
                        <select name="eventName" id="eventSelect" required>
                            <option value="">Choose event</option>
                            <option>Tech Conference 2026</option>
                            <option>Wedding Celebration</option>
                            <option>Startup Pitch Fest</option>
                            <option>Music Concert</option>
                            <option>College Cultural Fest</option>
                            <option>Birthday Bash</option>
                            <option>Art Exhibition</option>
                            <option>Food Carnival</option>
                            <option>Sports Tournament</option>
                            <option>New Year Celebration</option>
                        </select>
                    </label>
                    <label>Payment option
                        <select name="paymentOption" required>
                            <option value="">Choose payment</option>
                            <option>UPI</option>
                            <option>Credit Card</option>
                            <option>Debit Card</option>
                            <option>Net Banking</option>
                            <option>Wallet</option>
                            <option>Cash at Venue</option>
                        </select>
                    </label>
                    <button class="btn primary full" type="submit">Submit Registration</button>
                </form>
                <% } %>
            </div>

            <aside class="host-panel reveal">
                <p class="eyebrow">Host menu studio</p>
                <h2>Flexible catering details</h2>
                <div class="control-grid">
                    <label>Cuisine
                        <select>
                            <option>Indian Fusion</option>
                            <option>Italian</option>
                            <option>Continental</option>
                            <option>Street Food</option>
                            <option>South Indian</option>
                        </select>
                    </label>
                    <label>Catering style
                        <select>
                            <option>Buffet</option>
                            <option>Live Counters</option>
                            <option>Plated Dinner</option>
                            <option>Food Trucks</option>
                        </select>
                    </label>
                    <label>Dietary choices
                        <select>
                            <option>Vegetarian + Non-vegetarian</option>
                            <option>Pure Vegetarian</option>
                            <option>Vegan Friendly</option>
                            <option>Jain Options</option>
                            <option>Gluten Free</option>
                        </select>
                    </label>
                    <label>Personalized notes
                        <textarea rows="4" placeholder="Example: no onion garlic counter, kids menu, sugar-free desserts"></textarea>
                    </label>
                </div>
            </aside>
        </section>

        <section id="analytics" class="analytics-section">
            <div class="section-heading reveal">
                <p class="eyebrow">Analytics dashboard</p>
                <h2>Dummy insights for registrations, revenue, and attendance</h2>
            </div>
            <div class="dashboard-grid">
                <article class="metric-card reveal">
                    <span>Total Registrations</span>
                    <strong>1,842</strong>
                    <p>+18% from last demo cycle</p>
                </article>
                <article class="metric-card reveal">
                    <span>Revenue</span>
                    <strong>Rs.9.4L</strong>
                    <p>Highest contribution from celebrations</p>
                </article>
                <article class="metric-card reveal">
                    <span>Attendance</span>
                    <strong>87%</strong>
                    <p>Projected check-in rate</p>
                </article>
                <article class="chart-card wide reveal">
                    <h3>Registrations per event</h3>
                    <div class="bar-chart">
                        <span style="--value:82%">Tech</span>
                        <span style="--value:68%">Wedding</span>
                        <span style="--value:52%">Pitch</span>
                        <span style="--value:93%">Concert</span>
                        <span style="--value:74%">Fest</span>
                        <span style="--value:44%">Birthday</span>
                        <span style="--value:38%">Art</span>
                        <span style="--value:61%">Food</span>
                        <span style="--value:57%">Sports</span>
                        <span style="--value:88%">New Year</span>
                    </div>
                </article>
                <article class="chart-card reveal">
                    <h3>Revenue mix</h3>
                    <div class="donut-chart"><span>Rs.9.4L</span></div>
                    <p>Tickets, catering, sponsorships</p>
                </article>
                <article class="chart-card reveal">
                    <h3>Attendance split</h3>
                    <div class="mini-bars">
                        <span><b style="height:88%"></b>VIP</span>
                        <span><b style="height:72%"></b>General</span>
                        <span><b style="height:64%"></b>Students</span>
                        <span><b style="height:54%"></b>Hosts</span>
                    </div>
                </article>
            </div>
        </section>
    </main>

    <footer id="contact" class="footer">
        <div>
            <h2>Eventra</h2>
            <p>Advanced Java Event Management mini-project with modern UI, servlet registration, analytics, and host customization.</p>
        </div>
        <div>
            <h3>Contact</h3>
            <p>Email: hello@eventra.demo</p>
            <p>Phone: +91 98765 43210</p>
            <p>Location: Bengaluru, India</p>
        </div>
        <div>
            <h3>Social</h3>
            <p><a href="#">Instagram</a> | <a href="#">LinkedIn</a> | <a href="#">X</a> | <a href="#">YouTube</a></p>
        </div>
    </footer>

    <script src="${pageContext.request.contextPath}/assets/js/eventra.js"></script>
</body>
</html>
