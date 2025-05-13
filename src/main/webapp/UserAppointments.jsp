<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Appointments | Real Estate Dashboard</title>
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

    .dashboard-card {
      background: var(--card-bg);
      border-radius: 10px;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
      margin-bottom: 20px;
      width: auto;
      height: auto;
      border: none;
    }

    .status-badge {
      padding: 5px 10px;
      border-radius: 20px;
      font-size: 0.8rem;
      font-weight: 500;
    }

    .status-pending {
      background-color: #fff3cd;
      color: #856404;
    }

    .status-confirmed {
      background-color: #d4edda;
      color: #155724;
    }

    .status-cancelled {
      background-color: #f8d7da;
      color: #721c24;
    }

    .status-completed {
      background-color: #e2e3e5;
      color: #383d41;
    }

    .appointment-card {
      transition: all 0.3s;
      cursor: pointer;
    }

    .appointment-card:hover {
      transform: translateY(-3px);
      box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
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
      <div class="dashboard-card p-4 mb-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
          <h4 class="mb-0">
            <i class="bi bi-calendar-check text-primary me-2"></i>My Appointments
          </h4>
          <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#newAppointmentModal">
            <i class="bi bi-plus-circle me-1"></i> New Appointment
          </button>
        </div>

        <div class="row mb-4">
          <div class="col-md-6">
            <div class="input-group">
              <span class="input-group-text"><i class="bi bi-search"></i></span>
              <input type="text" class="form-control" placeholder="Search appointments..." id="appointmentSearch">
            </div>
          </div>
          <div class="col-md-3">
            <select class="form-select" id="statusFilter" name="statusFilter">
              <option value="all">All Status</option>
              <option value="pending">Pending</option>
              <option value="confirmed">Confirmed</option>
              <option value="completed">Completed</option>
              <option value="cancelled">Cancelled</option>
            </select>
          </div>
          <div class="col-md-3">
            <select class="form-select" id="dateSort" name="dataSort">
              <option value="newest">Newest First</option>
              <option value="oldest">Oldest First</option>
            </select>
          </div>
        </div>

        <div class="row" id="appointmentsContainer">
          <c:forEach items="${appointments}" var="appointment">
            <div class="col-md-6 mb-4">
              <div class="card appointment-card h-100">
                <div class="card-body">
                  <div class="d-flex justify-content-between align-items-start mb-3">
                    <div>
                      <h5 class="card-title mb-1">${appointment.type}</h5>
                      <p class="card-text text-muted small mb-2">
                        <i class="bi bi-clock me-1"></i> ${appointment.dateTime}
                      </p>
                    </div>
                    <span class="status-badge status-${appointment.status.toLowerCase()}">
                        ${appointment.status}
                    </span>
                  </div>

                  <div class="d-flex align-items-center mb-3">
                    <img src="${appointment.agentImage}" class="rounded-circle me-3" width="50" alt="Agent">
                    <div>
                      <h6 class="mb-0">${appointment.agentName}</h6>
                      <p class="text-muted small mb-0">
                        <i class="bi bi-telephone me-1"></i> ${appointment.agentPhone}
                      </p>
                    </div>
                  </div>

                  <c:if test="${not empty appointment.notes}">
                    <div class="mb-3">
                      <p class="small text-muted mb-1">Notes:</p>
                      <p class="mb-0">${appointment.notes}</p>
                    </div>
                  </c:if>

                  <div class="d-flex justify-content-end gap-2">
                    <c:if test="${appointment.status == 'Pending' || appointment.status == 'Confirmed'}">
                      <button class="btn btn-sm btn-outline-danger" onclick="cancelAppointment('${appointment.id}')">
                        <i class="bi bi-x-circle me-1"></i> Cancel
                      </button>
                    </c:if>
                    <button class="btn btn-sm btn-outline-primary" data-bs-toggle="modal"
                            data-bs-target="#editAppointmentModal" onclick="loadAppointmentForEdit('${appointment.id}')">
                      <i class="bi bi-pencil me-1"></i> Edit
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </c:forEach>
        </div>
      </div>
    </div>
  </div>
</div>

<div class="modal fade" id="newAppointmentModal" tabindex="-1" aria-labelledby="newAppointmentModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="newAppointmentModalLabel">Schedule New Appointment</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <form action="${pageContext.request.contextPath}/user-appointments" method="post" id="newAppointmentForm">
          <div class="row">
            <div class="col-md-6 mb-3">
              <label class="form-label">Agent</label>
              <select class="form-select" name="agentName" required>
                <option value="">Select Agent</option>
                <c:forEach items="${agents}" var="agent">
                  <option value="${agent.name}">${agent.name}</option>
                </c:forEach>
              </select>
            </div>
          </div>

          <div class="row">
            <div class="col-md-6 mb-3">
              <label class="form-label">Appointment Type</label>
              <select class="form-select" name="appointmentType" required>
                <option value="">Select Type</option>
                <option value="Virtual Tour">Virtual Tour</option>
                <option value="In-Person Viewing">In-Person Viewing</option>
                <option value="Consultation">Consultation</option>
                <option value="Document Signing">Document Signing</option>
              </select>
            </div>
            <div class="col-md-6 mb-3">
              <label class="form-label">Priority</label>
              <select class="form-select" name="priority">
                <option value="Normal">Normal</option>
                <option value="High">High</option>
                <option value="Urgent">Urgent</option>
              </select>
            </div>
          </div>

          <div class="row">
            <div class="col-md-6 mb-3">
              <label class="form-label">Date</label>
              <input type="date" class="form-control" name="appointmentDate" required>
            </div>
            <div class="col-md-6 mb-3">
              <label class="form-label">Time</label>
              <input type="time" class="form-control" name="appointmentTime" required>
            </div>
          </div>

          <div class="mb-3">
            <label class="form-label">Notes (Optional)</label>
            <textarea class="form-control" name="notes" rows="3"></textarea>
          </div>
        </form>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
        <button type="submit" form="newAppointmentForm" class="btn btn-primary">Schedule Appointment</button>
      </div>
    </div>
  </div>
</div>

<!-- Edit Appointment Modal -->
<div class="modal fade" id="editAppointmentModal" tabindex="-1" aria-labelledby="editAppointmentModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="editAppointmentModalLabel">Edit Appointment</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <form id="editAppointmentForm">
          <input type="hidden" name="appointmentId" id="editAppointmentId">
          <div class="row">
            <div class="col-md-6 mb-3">
              <label class="form-label">Agent</label>
              <input type="text" class="form-control" id="editAgentName" readonly>
            </div>
          </div>

          <div class="row">
            <div class="col-md-6 mb-3">
              <label class="form-label">Appointment Type</label>
              <select class="form-select" name="appointmentType" id="editAppointmentType" required>
                <option value="">Select Type</option>
                <option value="Virtual Tour">Virtual Tour</option>
                <option value="In-Person Viewing">In-Person Viewing</option>
                <option value="Consultation">Consultation</option>
                <option value="Document Signing">Document Signing</option>
              </select>
            </div>
            <div class="col-md-6 mb-3">
              <label class="form-label">Priority</label>
              <select class="form-select" name="priority" id="editPriority">
                <option value="Normal">Normal</option>
                <option value="High">High</option>
                <option value="Urgent">Urgent</option>
              </select>
            </div>
          </div>

          <div class="row">
            <div class="col-md-6 mb-3">
              <label class="form-label">Date</label>
              <input type="date" class="form-control" name="appointmentDate" id="editAppointmentDate" required>
            </div>
            <div class="col-md-6 mb-3">
              <label class="form-label">Time</label>
              <input type="time" class="form-control" name="appointmentTime" id="editAppointmentTime" required>
            </div>
          </div>

          <div class="mb-3">
            <label class="form-label">Notes (Optional)</label>
            <textarea class="form-control" name="notes" id="editNotes" rows="3"></textarea>
          </div>
        </form>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-primary" onclick="updateAppointment()">Save Changes</button>
      </div>
    </div>
  </div>
</div>

<div class="modal fade" id="resultModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-body text-center p-4">
        <div id="resultIcon" style="font-size: 3rem;"></div>
        <h4 id="resultMessage" class="my-3">${modalMessage}</h4>
      </div>
      <div class="modal-footer justify-content-center">
        <button type="button" class="btn btn-primary" data-bs-dismiss="modal">OK</button>
      </div>
    </div>
  </div>
</div>

<c:if test="${not empty modalMessage}">
  <script>
    document.addEventListener("DOMContentLoaded", function () {
      var resultModal = new bootstrap.Modal(document.getElementById('resultModal'));
      resultModal.show();
    });
  </script>
</c:if>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // Function to handle new appointment submission
  function submitNewAppointment() {
    const form = document.getElementById('newAppointmentForm');
    const formData = new FormData(form);

    fetch('${pageContext.request.contextPath}/api/appointments', {
      method: 'POST',
      body: formData
    })
            .then(response => {
              if (response.ok) {
                alert('Appointment scheduled successfully!');
                const modal = bootstrap.Modal.getInstance(document.getElementById('newAppointmentModal'));
                modal.hide();
                window.location.reload();
              } else {
                throw new Error('Failed to schedule appointment');
              }
            })
            .catch(error => {
              console.error('Error:', error);
              alert('Error scheduling appointment. Please try again.');
            });
  }

  // Function to load appointment data for editing
  function loadAppointmentForEdit(appointmentId) {
    fetch(`\${pageContext.request.contextPath}/api/appointments/\${appointmentId}`)
            .then(response => response.json())
            .then(data => {
              document.getElementById('editAppointmentId').value = data.id;
              document.getElementById('editAgentName').value = data.agentName;
              document.getElementById('editPropertyId').value = data.propertyId || '';
              document.getElementById('editAppointmentType').value = data.type;
              document.getElementById('editPriority').value = data.priority || 'Normal';
              document.getElementById('editAppointmentDate').value = data.date.split('T')[0];
              document.getElementById('editAppointmentTime').value = data.time;
              document.getElementById('editNotes').value = data.notes || '';
            })
            .catch(error => {
              console.error('Error:', error);
              alert('Error loading appointment details.');
            });
  }

  // Function to update appointment
  function updateAppointment() {
    const form = document.getElementById('editAppointmentForm');
    const formData = new FormData(form);
    const appointmentId = document.getElementById('editAppointmentId').value;

    fetch(`\${pageContext.request.contextPath}/api/appointments/\${appointmentId}`, {
      method: 'PUT',
      body: formData
    })
            .then(response => {
              if (response.ok) {
                alert('Appointment updated successfully!');
                const modal = bootstrap.Modal.getInstance(document.getElementById('editAppointmentModal'));
                modal.hide();
                window.location.reload();
              } else {
                throw new Error('Failed to update appointment');
              }
            })
            .catch(error => {
              console.error('Error:', error);
              alert('Error updating appointment. Please try again.');
            });
  }

  // Function to cancel appointment
  function cancelAppointment(appointmentId) {
    if (confirm('Are you sure you want to cancel this appointment?')) {
      fetch(`\${pageContext.request.contextPath}/api/appointments/\${appointmentId}/cancel`, {
        method: 'PUT'
      })
              .then(response => {
                if (response.ok) {
                  alert('Appointment cancelled successfully!');
                  window.location.reload();
                } else {
                  throw new Error('Failed to cancel appointment');
                }
              })
              .catch(error => {
                console.error('Error:', error);
                alert('Error cancelling appointment. Please try again.');
              });
    }
  }

  // Initialize date picker to only allow future dates
  document.addEventListener('DOMContentLoaded', function() {
    const today = new Date().toISOString().split('T')[0];
    document.querySelectorAll('input[type="date"]').forEach(input => {
      input.min = today;
    });

    // Appointment search and filter functionality
    const appointmentSearch = document.getElementById('appointmentSearch');
    const statusFilter = document.getElementById('statusFilter');
    const dateSort = document.getElementById('dateSort');
    const appointmentsContainer = document.getElementById('appointmentsContainer');

    appointmentSearch.addEventListener('input', filterAppointments);
    statusFilter.addEventListener('change', filterAppointments);
    dateSort.addEventListener('change', filterAppointments);

    function filterAppointments() {
      const searchTerm = appointmentSearch.value.toLowerCase();
      const status = statusFilter.value;
      const sortBy = dateSort.value;

      // In a real application, you would make an AJAX call here
      // This is just a client-side simulation
      const appointmentCards = appointmentsContainer.querySelectorAll('.col-md-6');

      appointmentCards.forEach(card => {
        const type = card.querySelector('.card-title').textContent.toLowerCase();
        const agentName = card.querySelector('h6').textContent.toLowerCase();
        const statusText = card.querySelector('.status-badge').textContent.toLowerCase();
        const matchesSearch = type.includes(searchTerm) || agentName.includes(searchTerm);
        const matchesStatus = status === 'all' || statusText.includes(status);

        card.style.display = (matchesSearch && matchesStatus) ? 'block' : 'none';
      });

      // Sorting would be implemented similarly
    }
  });
</script>
</body>
</html>