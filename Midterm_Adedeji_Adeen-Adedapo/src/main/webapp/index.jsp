<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employment Application</title>
<style>
    body { font-family: Arial, sans-serif; background:#f6f6f6; }
    .card { width: 720px; margin: 30px auto; background:#fff; border:1px solid #ccc; padding: 18px; }
    .header { display:flex; justify-content:space-between; align-items:center; }
    .title { background:#111; color:#fff; padding:10px 14px; font-weight:bold; }
    fieldset { border:1px solid #ccc; margin-top: 12px; }
    legend { font-weight:bold; padding: 0 6px; }
    .row { display:flex; gap:14px; margin: 10px 0; }
    .col { flex:1; }
    label { display:block; font-size: 13px; margin-bottom: 4px; }
    input { width:100%; padding:8px; box-sizing:border-box; }
    .submit-row { display:flex; justify-content:flex-end; margin-top: 16px; }
    button { padding:10px 16px; cursor:pointer; }
    .hint { font-size: 12px; color:#444; margin-top:4px; }
</style>
</head>
<body>
<div class="card">
    <div class="header">
        <div><b>John Company</b></div>
        <div class="title">Employment Application</div>
    </div>

    <form action="<%= request.getContextPath() %>/RegisterServlet" method="post">
        <fieldset>
            <legend>Personal Information</legend>

            <div class="row">
                <div class="col">
                    <label for="fullName">Full Name</label>
                    <!-- Only characters, up to 50 -->
                    <input
                        id="fullName"
                        name="fullName"
                        type="text"
                        maxlength="50"
                        pattern="[A-Za-z\s]{1,50}"
                        required
                        autocomplete="name"
                        placeholder="e.g., John Doe"
                    />
                    <div class="hint">Letters and spaces only (max 50 characters).</div>
                </div>
            </div>

            <div class="row">
                <div class="col">
                    <label for="contactNumber">Contact Number</label>
                    <!-- Exactly 10 digits -->
                    <input
                        id="contactNumber"
                        name="contactNumber"
                        type="text"
                        inputmode="numeric"
                        pattern="\d{10}"
                        maxlength="10"
                        required
                        placeholder="10 digits"
                    />
                    <div class="hint">Exactly 10 digits (e.g., 1234567890).</div>
                </div>

                <div class="col">
                    <label for="email">Email Address</label>
                    <!-- Must be email type -->
                    <input
                        id="email"
                        name="email"
                        type="email"
                        required
                        autocomplete="email"
                        placeholder="name@example.com"
                    />
                </div>
            </div>
        </fieldset>

        <fieldset>
            <legend>Employment Eligibility</legend>

            <div class="row">
                <div class="col">
                    <label for="dateAvailable">Date Available</label>
                    <!-- Date only -->
                    <input
                        id="dateAvailable"
                        name="dateAvailable"
                        type="date"
                        required
                    />
                </div>

                <div class="col">
                    <label for="salary">Desired Salary</label>
                    <!-- up to 6 digits then '.' then 2 digits -->
                    <input
                        id="salary"
                        name="salary"
                        type="text"
                        inputmode="decimal"
                        pattern="\d{1,6}\.\d{2}"
                        required
                        placeholder="999900.60"
                    />
                    <div class="hint">Format: up to 6 digits + dot + 2 decimals (e.g., 55000.00).</div>
                </div>
            </div>
        </fieldset>

        <!-- Signature replaced with submit button -->
        <div class="submit-row">
            <button type="submit">Submit Application</button>
        </div>
    </form>
</div>
</body>
</html>
