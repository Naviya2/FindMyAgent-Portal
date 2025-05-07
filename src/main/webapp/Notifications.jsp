<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notifications | Real Estate Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        /* Reuse styles from Dashboard.jsp */
        :root {
            --primary-bg: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            --card-bg: rgba(255, 255, 255, 0.95);
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --sidebar-width: 280px;
        }

        body {
            background: var(--primary-bg);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .sidebar-container {
            width: var(--sidebar-width);
            position: sticky;
            top: 0;
            height: 100vh;
        }

        .dashboard-card {
            background: var(--card-bg);
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            margin-bottom: 20px;
            border: none;
        }

        .profile-img {
            width: 90px;
            height: 90px;
            object-fit: cover;
        }

        .notification-item {
            border-left: 4px solid transparent;
            transition: all 0.2s;
        }

        .notification-item.unread {
            border-left-color: var(--secondary-color);
            background-color: rgba(52, 152, 219, 0.05);
        }

        .notification-item:hover {
            background-color: rgba(0, 0, 0, 0.03);
        }

        .notification-type {
            display: inline-block;
            padding: 3px 8px;
            border-radius: 4px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
        }

        .type-appointment {
            background-color: #e3f2fd;
            color: #1976d2;
        }

        .type-message {
            background-color: #e8f5e9;
            color: #388e3c;
        }

        .type-system {
            background-color: #f3e5f5;
            color: #8e24aa;
        }

        .notification-time {
            font-size: 0.8rem;
            color: #6c757d;
        }

        .mark-all-read {
            cursor: pointer;
        }
    </style>
</head>
<body>
<div class="container-fluid py-6">
    <div class="d-flex justify-content-center align-items-center mb-4 py-3">
        <h1 class="text-white"><i class="bi bi-house-heart"></i> FindMyAgent</h1>
    </div>

    <div class="row justify-content-center">
        <div class="col-md-9">
            <div class="dashboard-card p-4">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h4 class="mb-0">
                        <i class="bi bi-bell-fill text-primary me-2"></i>Notifications
                    </h4>
                    <div>
                        <button class="btn btn-sm btn-outline-primary me-2" onclick="markAllAsRead()">
                            <i class="bi bi-check-all me-1"></i> Mark all as read
                        </button>
                        <button class="btn btn-sm btn-outline-danger" onclick="clearAllNotifications()">
                            <i class="bi bi-trash me-1"></i> Clear all
                        </button>
                    </div>
                </div>

                <div class="mb-3">
                    <div class="btn-group btn-group-sm" role="group">
                        <button type="button" class="btn btn-outline-primary active">All</button>
                        <button type="button" class="btn btn-outline-primary">Appointments</button>
                        <button type="button" class="btn btn-outline-primary">Messages</button>
                        <button type="button" class="btn btn-outline-primary">System</button>
                    </div>
                </div>

                <div class="list-group" id="notificationsList">
                    <c:forEach items="${notifications}" var="notification">
                        <a href="${notification.link}" class="list-group-item list-group-item-action notification-item ${notification.read ? '' : 'unread'}">
                            <div class="d-flex justify-content-between align-items-start">
                                <div class="me-3">
                                    <span class="notification-type type-${notification.type.toLowerCase()}">${notification.type}</span>
                                </div>
                                <small class="notification-time">
                                    <i class="bi bi-clock me-1"></i> ${notification.timeAgo}
                                </small>
                            </div>
                            <div class="mt-2">
                                    ${notification.message}
                            </div>
                            <c:if test="${!notification.read}">
                                <div class="text-end mt-2">
                                    <button class="btn btn-sm btn-outline-secondary btn-sm" onclick="markAsRead(event, '${notification.id}')">
                                        <i class="bi bi-check me-1"></i> Mark as read
                                    </button>
                                </div>
                            </c:if>
                        </a>
                    </c:forEach>
                </div>

                <div class="d-flex justify-content-center mt-4">
                    <button class="btn btn-outline-primary" id="loadMoreNotifications">
                        <i class="bi bi-arrow-down me-1"></i> Load More
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Function to mark a single notification as read
    function markAsRead(event, notificationId) {
        event.preventDefault();
        event.stopPropagation();

        fetch(`\${pageContext.request.contextPath}/api/notifications/\${notificationId}/read`, {
            method: 'PUT'
        })
            .then(response => {
                if (response.ok) {
                    const notificationItem = event.target.closest('.notification-item');
                    notificationItem.classList.remove('unread');
                    notificationItem.querySelector('.text-end').remove();

                    // Update unread count in sidebar
                    const unreadBadge = document.querySelector('.nav-link.active .badge');
                    if (unreadBadge) {
                        const currentCount = parseInt(unreadBadge.textContent);
                        if (currentCount > 0) {
                            unreadBadge.textContent = currentCount - 1;
                        }
                    }
                } else {
                    throw new Error('Failed to mark notification as read');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Error marking notification as read. Please try again.');
            });
    }

    // Function to mark all notifications as read
    function markAllAsRead() {
        fetch('${pageContext.request.contextPath}/api/notifications/mark-all-read', {
            method: 'PUT'
        })
            .then(response => {
                if (response.ok) {
                    document.querySelectorAll('.notification-item.unread').forEach(item => {
                        item.classList.remove('unread');
                        const markAsReadBtn = item.querySelector('.text-end');
                        if (markAsReadBtn) {
                            markAsReadBtn.remove();
                        }
                    });

                    // Update unread count in sidebar
                    const unreadBadge = document.querySelector('.nav-link.active .badge');
                    if (unreadBadge) {
                        unreadBadge.textContent = '0';
                    }
                } else {
                    throw new Error('Failed to mark all notifications as read');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Error marking all notifications as read. Please try again.');
            });
    }

    // Function to clear all notifications
    function clearAllNotifications() {
        if (confirm('Are you sure you want to clear all notifications?')) {
            fetch('${pageContext.request.contextPath}/api/notifications/clear-all', {
                method: 'DELETE'
            })
                .then(response => {
                    if (response.ok) {
                        document.getElementById('notificationsList').innerHTML = '<div class="text-center py-4 text-muted">No notifications found</div>';

                        // Update unread count in sidebar
                        const unreadBadge = document.querySelector('.nav-link.active .badge');
                        if (unreadBadge) {
                            unreadBadge.textContent = '0';
                        }
                    } else {
                        throw new Error('Failed to clear all notifications');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('Error clearing all notifications. Please try again.');
                });
        }
    }

    // Load more notifications
    document.getElementById('loadMoreNotifications').addEventListener('click', function() {
        const currentCount = document.querySelectorAll('#notificationsList .list-group-item').length;

        fetch(`\${pageContext.request.contextPath}/api/notifications?offset=\${currentCount}`)
            .then(response => response.json())
            .then(data => {
                if (data.length > 0) {
                    const notificationsList = document.getElementById('notificationsList');

                    data.forEach(notification => {
                        const notificationItem = document.createElement('a');
                        notificationItem.className = `list-group-item list-group-item-action notification-item \${notification.read ? '' : 'unread'}`;
                        notificationItem.href = notification.link;

                        notificationItem.innerHTML = `
            <div class="d-flex justify-content-between align-items-start">
              <div class="me-3">
                <span class="notification-type type-\${notification.type.toLowerCase()}">\${notification.type}</span>
              </div>
              <small class="notification-time">
                <i class="bi bi-clock me-1"></i> \${notification.timeAgo}
              </small>
            </div>
            <div class="mt-2">
              \${notification.message}
            </div>
            \${!notification.read ? `
                            <div class="text-end mt-2">
                            <button class="btn btn-sm btn-outline-secondary btn-sm" onclick="markAsRead(event, '\${notification.id}')">
                            <i class="bi bi-check me-1"></i> Mark as read
                    </button>
                    </div>
                        ` : ''}
          `;

                        notificationsList.appendChild(notificationItem);
                    });

                    if (data.length < 10) {
                        this.style.display = 'none';
                    }
                } else {
                    this.style.display = 'none';
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Error loading more notifications. Please try again.');
            });
    });
</script>
</body>
</html>