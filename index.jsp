<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Expense Tracker | Personal Finance Management</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
</head>
<body class="home-page">

    <header class="home-header">
        <div class="home-container nav-wrap">
            <div class="brand-box">
                <div class="brand-icon">&#8377;</div>
                <div>
                    <h1 class="brand-title">ExpenseTracker</h1>
                    <p class="brand-subtitle">Personal Finance Management</p>
                </div>
            </div>

            <nav class="home-nav">
                <a href="#features">Features</a>
                <a href="#about">About</a>
                <a href="login.jsp" class="nav-login">Login</a>
                <a href="register.jsp" class="nav-register">Register</a>
            </nav>
        </div>
    </header>

    <section class="home-hero">
        <div class="home-container hero-layout">
            <div class="hero-left">
                <span class="hero-tag">Smart Expense Management</span>
                <h2 class="hero-main-title">
                    Track your spending, manage your budget, and make better financial decisions.
                </h2>
                <p class="hero-description">
                    A professional web-based expense management system to record daily expenses,
                    view categorized summaries, monitor spending patterns, and maintain financial control.
                </p>

                <div class="hero-btns">
                    <a href="register.jsp" class="hero-primary-btn">Get Started</a>
                    <a href="login.jsp" class="hero-secondary-btn">Login</a>
                </div>

                <div class="hero-mini-grid">
                    <div class="hero-mini-card">
                        <h3>Track Expenses</h3>
                        <p>Save daily spending quickly and accurately.</p>
                    </div>
                    <div class="hero-mini-card">
                        <h3>View Reports</h3>
                        <p>Analyze monthly and category-wise expenses.</p>
                    </div>
                    <div class="hero-mini-card">
                        <h3>Stay Organized</h3>
                        <p>Manage finances with a structured dashboard.</p>
                    </div>
                </div>
            </div>

            <div class="hero-right">
                <div class="finance-card">
                    <div class="finance-card-head">
                        <h3>Monthly Snapshot</h3>
                        <span>April 2026</span>
                    </div>

                    <div class="finance-total-box">
                        <p>Total Expenses</p>
                        <h2>&#8377; 12,450</h2>
                    </div>

                    <div class="finance-small-grid">
                        <div class="finance-small-box">
                            <p>Food</p>
                            <h4>&#8377; 3,250</h4>
                        </div>
                        <div class="finance-small-box">
                            <p>Travel</p>
                            <h4>&#8377; 1,840</h4>
                        </div>
                        <div class="finance-small-box">
                            <p>Shopping</p>
                            <h4>&#8377; 2,100</h4>
                        </div>
                        <div class="finance-small-box">
                            <p>Bills</p>
                            <h4>&#8377; 4,100</h4>
                        </div>
                    </div>

                    <div class="budget-progress-block">
                        <div class="budget-progress-text">
                            <span>Budget Used</span>
                            <span>78%</span>
                        </div>
                        <div class="budget-progress-bar">
                            <div class="budget-progress-fill"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="feature-section" id="features">
        <div class="home-container">
            <div class="section-top">
                <span>Core Features</span>
                <h2>Everything needed for personal finance tracking</h2>
                <p>
                    Manage expenses, generate reports, classify categories, and monitor financial activity
                    in one organized system.
                </p>
            </div>

            <div class="feature-grid-home">
                <div class="feature-box-home">
                    <div class="feature-box-icon">👤</div>
                    <h3>User Registration</h3>
                    <p>Create an account and securely access your personal finance dashboard.</p>
                </div>

                <div class="feature-box-home">
                    <div class="feature-box-icon">💸</div>
                    <h3>Expense Entry</h3>
                    <p>Add expenses with title, amount, category, date, and description.</p>
                </div>

                <div class="feature-box-home">
                    <div class="feature-box-icon">📊</div>
                    <h3>Expense Reports</h3>
                    <p>View category-wise and summary reports for better analysis.</p>
                </div>

                <div class="feature-box-home">
                    <div class="feature-box-icon">🗂️</div>
                    <h3>Category Management</h3>
                    <p>Organize expenses into meaningful categories for easy tracking.</p>
                </div>

                <div class="feature-box-home">
                    <div class="feature-box-icon">🔐</div>
                    <h3>Secure Login</h3>
                    <p>Protected access using authentication and session management.</p>
                </div>

                <div class="feature-box-home">
                    <div class="feature-box-icon">📁</div>
                    <h3>Dashboard Control</h3>
                    <p>Use a central dashboard to review records and manage actions.</p>
                </div>
            </div>
        </div>
    </section>
    <section class="cta-home-section">
        <div class="home-container">
            <div class="cta-home-box">
                <h2>Start managing your expenses professionally</h2>
                <p>Create your account and take control of your financial records.</p>
                <div class="hero-btns center-btns">
                    <a href="register.jsp" class="hero-primary-btn">Create Account</a>
                    <a href="login.jsp" class="hero-secondary-btn light-btn">Login</a>
                </div>
            </div>
        </div>
    </section>

    <footer class="home-footer">
        <div class="home-container footer-row">
            <p>© 2026 ExpenseTracker. All Rights Reserved.</p>
            <p>Web Based Expense Management System for Personal Finance Tracking</p>
        </div>
    </footer>

</body>
</html>