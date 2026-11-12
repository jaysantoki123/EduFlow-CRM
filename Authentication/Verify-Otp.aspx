<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Verify-Otp.aspx.cs" Inherits="EduFlow.Authentication.Verify_Otp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Verify OTP - Education CRM</title>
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
            max-width: 460px;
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
            margin-bottom: 28px;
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

        .email-info-card {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            padding: 12px 14px;
            margin-bottom: 22px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .email-info-icon {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: rgba(79, 70, 229, 0.1);
            color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            font-size: 16px;
        }

        .form-label {
            font-size: 13px;
            font-weight: 600;
            color: var(--on-surface);
            margin-bottom: 8px;
            letter-spacing: 0.04em;
            text-transform: uppercase;
        }

        .otp-input {
            height: 56px;
            border: 2px solid var(--border-subtle);
            border-radius: 0.75rem;
            padding: 8px 16px;
            font-size: 26px;
            font-weight: 700;
            letter-spacing: 12px;
            text-align: center;
            color: var(--primary);
            font-family: 'Courier New', Courier, monospace;
            background: #ffffff;
            transition: all 0.25s ease;
        }

        .otp-input:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.15);
            background: #ffffff;
            outline: none;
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

        .resend-box {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 10px;
            font-size: 13px;
        }

        .field-error {
            display: block;
            color: #dc3545;
            font-size: 12.5px;
            margin-top: 5px;
            font-weight: 500;
        }
    </style>
</head>
<body>
    <div class="auth-container">
        <div class="auth-card">
            <div class="auth-header">
                <div class="auth-icon">
                    <i class="fas fa-shield-alt"></i>
                </div>
                <h1 class="auth-title">Verify OTP Code</h1>
                <p class="auth-subtitle">Enter the 6-digit verification code sent to your registered email address.</p>
            </div>

            <!-- Server Alert Messages -->
            <asp:Literal ID="litAlert" runat="server"></asp:Literal>

            <form id="verifyOtpForm" runat="server">
                <asp:HiddenField ID="hfEmail" runat="server" />

                <!-- Email Recipient Box -->
                <div class="email-info-card">
                    <div class="email-info-icon">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <div class="flex-grow-1 text-truncate">
                        <small class="text-muted d-block" style="font-size: 11px;">Verification Code Sent To</small>
                        <strong class="text-dark" style="font-size: 13.5px;"><asp:Literal ID="litEmailDisplay" runat="server" Text="your email"></asp:Literal></strong>
                    </div>
                    <a href="forgot-password.aspx" class="small text-decoration-none text-primary fw-semibold" title="Change email">Change</a>
                </div>

                <!-- OTP Input Field -->
                <div class="mb-3">
                    <label for="txtOTP" class="form-label">6-Digit Verification Code</label>
                    <asp:TextBox
                        ID="txtOTP"
                        runat="server"
                        CssClass="form-control otp-input"
                        placeholder="••••••"
                        MaxLength="6"
                        ClientIDMode="Static"
                        autocomplete="one-time-code"
                        inputmode="numeric">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator
                        ID="rfvOTP"
                        runat="server"
                        ControlToValidate="txtOTP"
                        CssClass="field-error"
                        Display="Dynamic"
                        ErrorMessage="Please enter the 6-digit OTP code."
                        ValidationGroup="VerifyGroup" />

                    <asp:RegularExpressionValidator
                        ID="revOTP"
                        runat="server"
                        ControlToValidate="txtOTP"
                        ValidationExpression="^\d{6}$"
                        CssClass="field-error"
                        Display="Dynamic"
                        ErrorMessage="OTP must be exactly 6 digits."
                        ValidationGroup="VerifyGroup" />
                </div>

                <!-- Resend OTP Action -->
                <div class="resend-box mb-4">
                    <span class="text-muted">Didn't receive code?</span>
                    <asp:LinkButton
                        ID="btnResendOTP"
                        runat="server"
                        CssClass="text-primary text-decoration-none fw-semibold"
                        CausesValidation="false"
                        OnClick="btnResendOTP_Click">
                        <i class="fas fa-redo-alt me-1"></i>Resend Code
                    </asp:LinkButton>
                </div>

                <!-- Submit Button -->
                <asp:LinkButton
                    ID="btnVerify"
                    runat="server"
                    CssClass="btn btn-primary w-100"
                    ValidationGroup="VerifyGroup"
                    OnClick="btnVerify_Click"
                    OnClientClick="if(Page_ClientValidate('VerifyGroup')) { showSpinner(); return true; } else { return false; }">
                    <span id="btnText"><i class="fas fa-check-circle me-2"></i>Verify OTP Code</span>
                    <span id="btnSpinner" class="spinner-border spinner-border-sm d-none" role="status">
                        <span class="visually-hidden">Validating...</span>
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
        function showSpinner() {
            document.getElementById('btnText').classList.add('d-none');
            document.getElementById('btnSpinner').classList.remove('d-none');
        }

        // Auto-focus OTP input on page load
        window.addEventListener('DOMContentLoaded', function () {
            var txt = document.getElementById('txtOTP');
            if (txt) {
                txt.focus();
                // Format numeric only
                txt.addEventListener('input', function () {
                    this.value = this.value.replace(/[^0-9]/g, '');
                });
            }
        });
    </script>
</body>
</html>
