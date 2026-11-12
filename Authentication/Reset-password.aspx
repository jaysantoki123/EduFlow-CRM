<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reset-password.aspx.cs" Inherits="EduFlow.Authentication.Reset_password" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create New Password - Education CRM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #4f46e5;
            --primary-dark: #3525cd;
            --secondary: #0051d5;
            --surface: #f9f9ff;
            --surface-bright: #ffffff;
            --on-surface: #111c2d;
            --on-surface-variant: #464555;
            --outline: #777587;
            --border-subtle: #E2E8F0;
            --sidebar-bg: #0F172A;
            --success: #22C55E;
            --error: #ba1a1a;
            --background-main: #F8FAFC;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px;
            position: relative;
            overflow: hidden;
        }

        body::before {
            content: '';
            position: absolute;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(79, 70, 229, 0.3) 0%, transparent 70%);
            top: -250px;
            right: -250px;
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }

        body::after {
            content: '';
            position: absolute;
            width: 400px;
            height: 400px;
            background: radial-gradient(circle, rgba(0, 81, 213, 0.2) 0%, transparent 70%);
            bottom: -200px;
            left: -200px;
            border-radius: 50%;
            animation: float 8s ease-in-out infinite reverse;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(20px); }
        }

        .auth-container {
            width: 100%;
            max-width: 480px;
            position: relative;
            z-index: 1;
        }

        .auth-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(14px);
            -webkit-backdrop-filter: blur(14px);
            border-radius: 1.25rem;
            border: 1px solid rgba(226, 232, 240, 0.8);
            padding: 40px 36px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }

        .auth-header {
            text-align: center;
            margin-bottom: 24px;
        }

        .auth-icon {
            width: 76px;
            height: 76px;
            background: linear-gradient(135deg, rgba(79, 70, 229, 0.12) 0%, rgba(0, 81, 213, 0.12) 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 18px;
            border: 2px solid rgba(79, 70, 229, 0.25);
        }

        .auth-icon i {
            color: var(--primary);
            font-size: 32px;
        }

        .auth-title {
            font-family: 'Montserrat', sans-serif;
            font-size: 26px;
            font-weight: 700;
            color: var(--on-surface);
            margin-bottom: 6px;
            line-height: 1.2;
        }

        .auth-subtitle {
            font-size: 13.5px;
            color: var(--on-surface-variant);
            line-height: 1.45;
        }

        .user-badge-box {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            padding: 10px 14px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .form-label {
            font-size: 12.5px;
            font-weight: 600;
            color: var(--on-surface);
            margin-bottom: 6px;
            letter-spacing: 0.04em;
            text-transform: uppercase;
        }

        .form-control {
            height: 48px;
            border: 1px solid var(--border-subtle);
            border-radius: 0.5rem;
            padding: 12px 16px;
            font-size: 14px;
            transition: all 0.3s ease;
            background: #ffffff;
        }

        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.15);
            background: #ffffff;
            outline: none;
        }

        .password-toggle {
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: var(--on-surface-variant);
            cursor: pointer;
            padding: 4px;
            font-size: 16px;
            z-index: 5;
        }

        .password-toggle:hover {
            color: var(--primary);
        }

        .field-error {
            display: block;
            color: #dc3545;
            font-size: 12.5px;
            margin-top: 5px;
            font-weight: 500;
        }

        .btn-primary {
            background: var(--primary);
            border-color: var(--primary);
            height: 48px;
            border-radius: 0.5rem;
            font-weight: 600;
            font-size: 15px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px -1px rgba(79, 70, 229, 0.2);
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .btn-primary:hover {
            background: var(--primary-dark);
            border-color: var(--primary-dark);
            box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.3);
            transform: translateY(-1px);
        }
    </style>
</head>
<body>
    <div class="auth-container">
        <div class="auth-card">
            <div class="auth-header">
                <div class="auth-icon">
                    <i class="fas fa-lock"></i>
                </div>
                <h1 class="auth-title">Create New Password</h1>
                <p class="auth-subtitle">Your identity has been verified. Choose a strong new password for your account.</p>
            </div>

            <!-- Server Alert Messages -->
            <asp:Literal ID="litAlert" runat="server"></asp:Literal>

            <!-- Verified User Badge -->
            <div class="user-badge-box">
                <i class="fas fa-user-check text-success fs-5"></i>
                <div class="flex-grow-1 text-truncate">
                    <small class="text-muted d-block" style="font-size: 11px;">Resetting password for</small>
                    <strong class="text-dark" style="font-size: 13.5px;"><asp:Literal ID="litEmailDisplay" runat="server" Text="User"></asp:Literal></strong>
                </div>
                <span class="badge bg-success-subtle text-success border border-success-subtle px-2 py-1" style="font-size: 11px;">
                    <i class="fas fa-check me-1"></i>OTP Verified
                </span>
            </div>

            <form id="resetPasswordForm" runat="server">
                <asp:HiddenField ID="hfEmail" runat="server" />
                <asp:HiddenField ID="hfOtp" runat="server" />

                <!-- New Password Field -->
                <div class="mb-3">
                    <label for="txtNewPassword" class="form-label">New Password</label>
                    <div style="position: relative;">
                        <asp:TextBox
                            ID="txtNewPassword"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Password"
                            placeholder="Enter new password"
                            ClientIDMode="Static">
                        </asp:TextBox>
                        <button type="button" class="password-toggle" id="toggleNewPassword" onclick="togglePassword('txtNewPassword', 'eyeIconNew')">
                            <i class="fas fa-eye" id="eyeIconNew"></i>
                        </button>
                    </div>

                    <asp:RequiredFieldValidator
                        ID="rfvNewPassword"
                        runat="server"
                        ControlToValidate="txtNewPassword"
                        CssClass="field-error"
                        Display="Dynamic"
                        ErrorMessage="New password is required."
                        ValidationGroup="ResetGroup" />

                    <asp:RegularExpressionValidator
                        ID="revNewPassword"
                        runat="server"
                        ControlToValidate="txtNewPassword"
                        CssClass="field-error"
                        Display="Dynamic"
                        ErrorMessage="Password must be at least 8 characters with uppercase, lowercase, and a number."
                        ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$"
                        ValidationGroup="ResetGroup" />
                </div>

                <!-- Confirm Password Field -->
                <div class="mb-4">
                    <label for="txtConfirmPassword" class="form-label">Confirm New Password</label>
                    <div style="position: relative;">
                        <asp:TextBox
                            ID="txtConfirmPassword"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Password"
                            placeholder="Re-enter new password"
                            ClientIDMode="Static">
                        </asp:TextBox>
                        <button type="button" class="password-toggle" id="toggleConfirmPassword" onclick="togglePassword('txtConfirmPassword', 'eyeIconConfirm')">
                            <i class="fas fa-eye" id="eyeIconConfirm"></i>
                        </button>
                    </div>

                    <asp:RequiredFieldValidator
                        ID="rfvConfirmPassword"
                        runat="server"
                        ControlToValidate="txtConfirmPassword"
                        CssClass="field-error"
                        Display="Dynamic"
                        ErrorMessage="Please confirm your new password."
                        ValidationGroup="ResetGroup" />

                    <asp:CompareValidator
                        ID="cvPasswords"
                        runat="server"
                        ControlToValidate="txtConfirmPassword"
                        ControlToCompare="txtNewPassword"
                        Operator="Equal"
                        CssClass="field-error"
                        Display="Dynamic"
                        ErrorMessage="Passwords do not match."
                        ValidationGroup="ResetGroup" />
                </div>

                <!-- Submit Button -->
                <asp:LinkButton
                    ID="btnResetPassword"
                    runat="server"
                    CssClass="btn btn-primary w-100"
                    ValidationGroup="ResetGroup"
                    OnClick="btnResetPassword_Click"
                    OnClientClick="if(Page_ClientValidate('ResetGroup')) { showSpinner(); return true; } else { return false; }">
                    <span id="btnText"><i class="fas fa-key me-2"></i>Reset Password</span>
                    <span id="btnSpinner" class="spinner-border spinner-border-sm d-none" role="status">
                        <span class="visually-hidden">Updating...</span>
                    </span>
                </asp:LinkButton>
            </form>

            <div class="text-center mt-4 pt-2 border-top">
                <a href="Login.aspx" class="text-decoration-none small text-muted">
                    <i class="fas fa-arrow-left me-1"></i>Back to Login
                </a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script type="text/javascript">
        function togglePassword(inputId, iconId) {
            const passwordInput = document.getElementById(inputId);
            const eyeIcon = document.getElementById(iconId);

            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                eyeIcon.classList.remove('fa-eye');
                eyeIcon.classList.add('fa-eye-slash');
            } else {
                passwordInput.type = 'password';
                eyeIcon.classList.remove('fa-eye-slash');
                eyeIcon.classList.add('fa-eye');
            }
        }

        function showSpinner() {
            document.getElementById('btnText').classList.add('d-none');
            document.getElementById('btnSpinner').classList.remove('d-none');
        }
    </script>
</body>
</html>
