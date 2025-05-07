<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Settings | Real Estate Dashboard</title>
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

    .settings-nav .nav-link {
      color: var(--primary-color);
      border-radius: 6px;
      padding: 0.75rem 1rem;
    }

    .settings-nav .nav-link.active {
      background-color: var(--secondary-color);
      color: white !important;
    }

    .settings-nav .nav-link:hover:not(.active) {
      background-color: rgba(52, 152, 219, 0.1);
    }

    .password-toggle {
      cursor: pointer;
      position: absolute;
      right: 10px;
      top: 50%;
      transform: translateY(-50%);
    }

    .profile-picture-upload {
      position: relative;
      display: inline-block;
    }

    .profile-picture-upload img {
      width: 120px;
      height: 120px;
      object-fit: cover;
      border-radius: 50%;
      border: 3px solid white;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    }

    .profile-picture-upload .upload-btn {
      position: absolute;
      bottom: 10px;
      right: 10px;
      background: var(--secondary-color);
      color: white;
      border-radius: 50%;
      width: 32px;
      height: 32px;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
    }

    .profile-picture-upload input {
      display: none;
    }

    .delete-account-btn {
      transition: all 0.3s;
    }

    .delete-account-btn:hover {
      transform: scale(1.02);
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
        <h4 class="mb-4">
          <i class="bi bi-gear-fill text-primary me-2"></i>Settings
        </h4>

        <div class="row">
          <div class="col-md-3">
            <ul class="nav flex-column settings-nav">
              <li class="nav-item">
                <a class="nav-link active" data-bs-toggle="pill" href="#profile">
                  <i class="bi bi-person me-2"></i>Profile
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link" data-bs-toggle="pill" href="#security">
                  <i class="bi bi-shield-lock me-2"></i>Security
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link" data-bs-toggle="pill" href="#notifications">
                  <i class="bi bi-bell me-2"></i>Notifications
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link" data-bs-toggle="pill" href="#privacy">
                  <i class="bi bi-lock me-2"></i>Privacy
                </a>
              </li>
              <li class="nav-item">
                <a class="nav-link" data-bs-toggle="pill" href="#account">
                  <i class="bi bi-person-x me-2"></i>Account
                </a>
              </li>
            </ul>
          </div>

          <div class="col-md-9">
            <div class="tab-content">
              <!-- Profile Tab -->
              <div class="tab-pane fade show active" id="profile">
                <h5 class="mb-4">Profile Settings</h5>
                <form id="profileForm">
                  <div class="text-center mb-4">
                    <div class="profile-picture-upload">
                      <img src="${pageContext.request.contextPath}/images/user.png" id="profileImage" alt="Profile Picture">
                      <div class="upload-btn" title="Change photo">
                        <i class="bi bi-camera"></i>
                        <input type="file" id="profileUpload" accept="image/*">
                      </div>
                    </div>
                  </div>

                  <div class="row mb-3">
                    <div class="col-md-6">
                      <label class="form-label">First Name</label>
                      <input type="text" class="form-control" name="firstName" value="${user.firstName}" required>
                    </div>
                    <div class="col-md-6">
                      <label class="form-label">Last Name</label>
                      <input type="text" class="form-control" name="lastName" value="${user.lastName}" required>
                    </div>
                  </div>

                  <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="email" class="form-control" name="email" value="${user.email}" required>
                  </div>

                  <div class="mb-3">
                    <label class="form-label">Phone Number</label>
                    <input type="tel" class="form-control" name="phone" value="${user.phone}">
                  </div>

                  <div class="mb-3">
                    <label class="form-label">Bio</label>
                    <textarea class="form-control" name="bio" rows="3">${user.bio}</textarea>
                  </div>

                  <div class="text-end">
                    <button type="submit" class="btn btn-primary">Update Profile</button>
                  </div>
                </form>
              </div>

              <!-- Security Tab -->
              <div class="tab-pane fade" id="security">
                <h5 class="mb-4">Security Settings</h5>
                <form id="securityForm">
                  <div class="mb-3">
                    <label class="form-label">Current Password</label>
                    <div class="position-relative">
                      <input type="password" class="form-control" name="currentPassword" required>
                      <i class="bi bi-eye-slash password-toggle" onclick="togglePassword(this)"></i>
                    </div>
                  </div>

                  <div class="mb-3">
                    <label class="form-label">New Password</label>
                    <div class="position-relative">
                      <input type="password" class="form-control" name="newPassword" required>
                      <i class="bi bi-eye-slash password-toggle" onclick="togglePassword(this)"></i>
                    </div>
                    <div class="form-text">Must be at least 8 characters long</div>
                  </div>

                  <div class="mb-4">
                    <label class="form-label">Confirm New Password</label>
                    <div class="position-relative">
                      <input type="password" class="form-control" name="confirmPassword" required>
                      <i class="bi bi-eye-slash password-toggle" onclick="togglePassword(this)"></i>
                    </div>
                  </div>

                  <div class="text-end">
                    <button type="submit" class="btn btn-primary">Change Password</button>
                  </div>
                </form>

                <div class="mt-5 pt-4 border-top">
                  <h6 class="mb-3">Two-Factor Authentication</h6>
                  <div class="d-flex justify-content-between align-items-center">
                    <div>
                      <p class="mb-1">Add an extra layer of security to your account</p>
                      <small class="text-muted">Status: <span class="text-danger">Disabled</span></small>
                    </div>
                    <button class="btn btn-sm btn-outline-primary">Enable 2FA</button>
                  </div>
                </div>
              </div>

              <!-- Notifications Tab -->
              <div class="tab-pane fade" id="notifications">
                <h5 class="mb-4">Notification Preferences</h5>
                <form id="notificationForm">
                  <div class="mb-4">
                    <h6 class="mb-3">Email Notifications</h6>
                    <div class="form-check form-switch mb-2">
                      <input class="form-check-input" type="checkbox" id="emailAppointments" checked>
                      <label class="form-check-label" for="emailAppointments">Appointment reminders and updates</label>
                    </div>
                    <div class="form-check form-switch mb-2">
                      <input class="form-check-input" type="checkbox" id="emailMessages" checked>
                      <label class="form-check-label" for="emailMessages">Messages from agents</label>
                    </div>
                    <div class="form-check form-switch mb-2">
                      <input class="form-check-input" type="checkbox" id="emailPromotions" checked>
                      <label class="form-check-label" for="emailPromotions">Promotions and offers</label>
                    </div>
                    <div class="form-check form-switch">
                      <input class="form-check-input" type="checkbox" id="emailNewsletter" checked>
                      <label class="form-check-label" for="emailNewsletter">Monthly newsletter</label>
                    </div>
                  </div>

                  <div class="mb-4">
                    <h6 class="mb-3">Push Notifications</h6>
                    <div class="form-check form-switch mb-2">
                      <input class="form-check-input" type="checkbox" id="pushAppointments" checked>
                      <label class="form-check-label" for="pushAppointments">Appointment reminders</label>
                    </div>
                    <div class="form-check form-switch mb-2">
                      <input class="form-check-input" type="checkbox" id="pushMessages" checked>
                      <label class="form-check-label" for="pushMessages">New messages</label>
                    </div>
                    <div class="form-check form-switch">
                      <input class="form-check-input" type="checkbox" id="pushRecommendations">
                      <label class="form-check-label" for="pushRecommendations">Property recommendations</label>
                    </div>
                  </div>

                  <div class="text-end">
                    <button type="submit" class="btn btn-primary">Save Preferences</button>
                  </div>
                </form>
              </div>

              <!-- Privacy Tab -->
              <div class="tab-pane fade" id="privacy">
                <h5 class="mb-4">Privacy Settings</h5>
                <form id="privacyForm">
                  <div class="mb-4">
                    <h6 class="mb-3">Profile Visibility</h6>
                    <div class="form-check mb-2">
                      <input class="form-check-input" type="radio" name="profileVisibility" id="visibilityPublic" checked>
                      <label class="form-check-label" for="visibilityPublic">
                        Public - Anyone can see your profile
                      </label>
                    </div>
                    <div class="form-check mb-2">
                      <input class="form-check-input" type="radio" name="profileVisibility" id="visibilityAgentsOnly">
                      <label class="form-check-label" for="visibilityAgentsOnly">
                        Agents only - Only registered agents can see your profile
                      </label>
                    </div>
                    <div class="form-check">
                      <input class="form-check-input" type="radio" name="profileVisibility" id="visibilityPrivate">
                      <label class="form-check-label" for="visibilityPrivate">
                        Private - Only you can see your profile
                      </label>
                    </div>
                  </div>

                  <div class="mb-4">
                    <h6 class="mb-3">Data Sharing</h6>
                    <div class="form-check form-switch mb-2">
                      <input class="form-check-input" type="checkbox" id="shareWithPartners" checked>
                      <label class="form-check-label" for="shareWithPartners">
                        Share my information with trusted partners for better service
                      </label>
                    </div>
                    <div class="form-check form-switch">
                      <input class="form-check-input" type="checkbox" id="shareAnalytics" checked>
                      <label class="form-check-label" for="shareAnalytics">
                        Allow analytics to improve FindMyAgent services
                      </label>
                    </div>
                  </div>

                  <div class="text-end">
                    <button type="submit" class="btn btn-primary">Save Privacy Settings</button>
                  </div>
                </form>
              </div>

              <!-- Account Tab -->
              <div class="tab-pane fade" id="account">
                <h5 class="mb-4">Account Management</h5>
                <div class="alert alert-warning mb-4">
                  <i class="bi bi-exclamation-triangle-fill me-2"></i>
                  Changes made here are permanent and cannot be undone.
                </div>

                <div class="mb-4">
                  <h6 class="mb-3">Download Your Data</h6>
                  <p class="small text-muted">
                    You can request a copy of all your personal data stored with FindMyAgent.
                  </p>
                  <button class="btn btn-outline-primary">Request Data Download</button>
                </div>

                <div class="mb-4 pt-3 border-top">
                  <h6 class="mb-3">Deactivate Account</h6>
                  <p class="small text-muted">
                    Your account will be temporarily deactivated. You can reactivate it by logging in again.
                  </p>
                  <button class="btn btn-outline-warning">Deactivate Account</button>
                </div>

                <div class="mt-5 pt-3 border-top">
                  <h6 class="mb-3 text-danger">Delete Account Permanently</h6>
                  <p class="small text-muted">
                    This will permanently delete your account and all associated data. This action cannot be undone.
                  </p>
                  <button class="btn btn-danger delete-account-btn" data-bs-toggle="modal" data-bs-target="#deleteAccountModal">
                    <i class="bi bi-trash me-1"></i> Delete Account
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- Delete Account Modal -->
<div class="modal fade" id="deleteAccountModal" tabindex="-1" aria-labelledby="deleteAccountModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header bg-danger text-white">
        <h5 class="modal-title" id="deleteAccountModalLabel">Delete Account</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <div class="alert alert-danger">
          <i class="bi bi-exclamation-octagon-fill me-2"></i>
          <strong>Warning:</strong> This action cannot be undone. All your data will be permanently deleted.
        </div>
        <p>To confirm account deletion, please enter your password:</p>
        <form id="deleteAccountForm">
          <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" class="form-control" name="password" required>
          </div>
          <div class="form-check mb-3">
            <input class="form-check-input" type="checkbox" id="confirmDelete" required>
            <label class="form-check-label" for="confirmDelete">
              I understand that this action is irreversible
            </label>
          </div>
        </form>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-danger" onclick="deleteAccount()">Delete Account Permanently</button>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // Toggle password visibility
  function togglePassword(icon) {
    const input = icon.previousElementSibling;
    if (input.type === 'password') {
      input.type = 'text';
      icon.classList.remove('bi-eye-slash');
      icon.classList.add('bi-eye');
    } else {
      input.type = 'password';
      icon.classList.remove('bi-eye');
      icon.classList.add('bi-eye-slash');
    }
  }

  // Handle profile picture upload
  document.getElementById('profileUpload').addEventListener('change', function(e) {
    if (e.target.files && e.target.files[0]) {
      const reader = new FileReader();
      reader.onload = function(event) {
        document.getElementById('profileImage').src = event.target.result;
      };
      reader.readAsDataURL(e.target.files[0]);
    }
  });

  // Submit profile form
  document.getElementById('profileForm').addEventListener('submit', function(e) {
    e.preventDefault();
    // Form submission logic would go here
    alert('Profile updated successfully!');
  });

  // Submit security form
  document.getElementById('securityForm').addEventListener('submit', function(e) {
    e.preventDefault();
    // Form submission logic would go here
    alert('Password changed successfully!');
  });

  // Submit notification preferences
  document.getElementById('notificationForm').addEventListener('submit', function(e) {
    e.preventDefault();
    // Form submission logic would go here
    alert('Notification preferences saved!');
  });

  // Submit privacy settings
  document.getElementById('privacyForm').addEventListener('submit', function(e) {
    e.preventDefault();
    // Form submission logic would go here
    alert('Privacy settings saved!');
  });

  // Delete account
  function deleteAccount() {
    if (confirm('Are you absolutely sure you want to permanently delete your account? This cannot be undone.')) {
      // Account deletion logic would go here
      alert('Account deleted successfully. You will be logged out.');
      window.location.href = '${pageContext.request.contextPath}/UserLogin.jsp';
    }
  }
</script>
</body>
</html>