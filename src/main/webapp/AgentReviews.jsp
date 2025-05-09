<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agent Reviews | Real Estate Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-bg: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            --card-bg: rgba(255, 255, 255, 0.95);
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
        }

        body {
            background: var(--primary-bg);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .dashboard-card {
            background: var(--card-bg);
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            margin-bottom: 20px;
            border: none;
        }

        .review-card {
            transition: all 0.3s;
            border-left: 4px solid var(--secondary-color);
        }

        .review-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
        }

        .rating {
            color: #ffc107;
            font-size: 1.2rem;
        }

        .agent-profile {
            text-align: center;
            padding: 20px;
        }

        .agent-img {
            width: 150px;
            height: 150px;
            object-fit: cover;
            border-radius: 50%;
            border: 5px solid white;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        .average-rating {
            font-size: 2.5rem;
            font-weight: bold;
            color: var(--secondary-color);
        }

        .star-rating {
            direction: rtl;
            display: inline-block;
        }

        .star-rating input[type=radio] {
            display: none;
        }

        .star-rating label {
            color: #ddd;
            font-size: 2rem;
            padding: 0 3px;
            cursor: pointer;
        }

        .star-rating input[type=radio]:checked ~ label,
        .star-rating label:hover,
        .star-rating label:hover ~ label {
            color: #ffc107;
        }
    </style>
</head>
<body>
<div class="container-fluid py-6">
    <div class="d-flex justify-content-center align-items-center mb-4 py-3">
        <h1 class="text-white"><i class="bi bi-house-heart"></i> FindMyAgent</h1>
    </div>

    <div class="row justify-content-center">
        <div class="col-md-10">
            <div class="dashboard-card p-4 mb-4">
                <div class="row">
                    <!-- Agent Profile Section -->
                    <div class="col-md-4">
                        <div class="agent-profile">
                            <img src="https://randomuser.me/api/portraits/women/65.jpg" class="agent-img mb-3" alt="Agent Profile">
                            <h3>Sarah Johnson</h3>
                            <p class="text-muted">Real Estate Agent</p>
                            <div class="mb-3">
                                <span class="average-rating">4.8</span>
                                <div class="rating mb-2">
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-half"></i>
                                </div>
                                <p class="text-muted small">Based on 24 reviews</p>
                            </div>
                            <div class="d-flex justify-content-center gap-2 mb-3">
                                <span class="badge bg-primary">Residential</span>
                                <span class="badge bg-success">Commercial</span>
                                <span class="badge bg-info">Luxury</span>
                            </div>
                            <p class="text-muted">
                                <i class="bi bi-geo-alt"></i> Serving New York and surrounding areas
                            </p>
                        </div>
                    </div>

                    <!-- Reviews Section -->
                    <div class="col-md-8">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <h4 class="mb-0">
                                <i class="bi bi-chat-square-text text-primary me-2"></i>Client Reviews
                            </h4>
                        </div>

                        <!-- Review Stats -->
                        <div class="row mb-4">
                            <div class="col-md-6">
                                <div class="card p-3 mb-3">
                                    <div class="d-flex justify-content-between">
                                        <span>5 stars</span>
                                        <span>18</span>
                                    </div>
                                    <div class="progress" style="height: 8px;">
                                        <div class="progress-bar bg-warning" style="width: 75%"></div>
                                    </div>
                                </div>
                                <div class="card p-3 mb-3">
                                    <div class="d-flex justify-content-between">
                                        <span>4 stars</span>
                                        <span>4</span>
                                    </div>
                                    <div class="progress" style="height: 8px;">
                                        <div class="progress-bar bg-warning" style="width: 17%"></div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="card p-3 mb-3">
                                    <div class="d-flex justify-content-between">
                                        <span>3 stars</span>
                                        <span>1</span>
                                    </div>
                                    <div class="progress" style="height: 8px;">
                                        <div class="progress-bar bg-warning" style="width: 4%"></div>
                                    </div>
                                </div>
                                <div class="card p-3">
                                    <div class="d-flex justify-content-between">
                                        <span>1-2 stars</span>
                                        <span>1</span>
                                    </div>
                                    <div class="progress" style="height: 8px;">
                                        <div class="progress-bar bg-warning" style="width: 4%"></div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Reviews List -->
                        <div id="reviewsContainer">
                            <!-- Example Review 1 -->
                            <div class="card review-card mb-3">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between mb-2">
                                        <div>
                                            <h5 class="card-title mb-0">Michael Thompson</h5>
                                            <p class="text-muted small mb-0">Purchased a home in Brooklyn</p>
                                        </div>
                                        <div class="rating">
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                        </div>
                                    </div>
                                    <p class="card-text">Sarah was absolutely phenomenal throughout our home buying process. Her knowledge of the Brooklyn market is unparalleled, and she negotiated a price that was $25k below asking!</p>
                                    <p class="text-muted small">
                                        <i class="bi bi-calendar me-1"></i> Reviewed on March 15, 2023
                                    </p>
                                </div>
                            </div>

                            <!-- Example Review 3 -->
                            <div class="card review-card mb-3">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between mb-2">
                                        <div>
                                            <h5 class="card-title mb-0">Robert Garcia</h5>
                                            <p class="text-muted small mb-0">Purchased an investment property</p>
                                        </div>
                                        <div class="rating">
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star"></i>
                                        </div>
                                    </div>
                                    <p class="card-text">Great experience overall. Sarah identified properties that matched my investment criteria perfectly. The only reason I'm not giving 5 stars is because one property fell through due to inspection issues.</p>
                                    <p class="text-muted small">
                                        <i class="bi bi-calendar me-1"></i> Reviewed on November 5, 2022
                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Initialize star rating functionality
    document.addEventListener('DOMContentLoaded', function() {
        const stars = document.querySelectorAll('.star-rating label');
        stars.forEach(star => {
            star.addEventListener('click', function() {
                const ratingInput = this.previousElementSibling;
                ratingInput.checked = true;
            });
        });

        // Search/filter functionality can be added here if needed
    });
</script>
</body>
</html>