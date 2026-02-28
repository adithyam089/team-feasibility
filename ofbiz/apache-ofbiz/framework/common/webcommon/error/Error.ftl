<!DOCTYPE html>
<html>
<head>
    <title>System Error</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>

    <style>
        :root {
            --primary-blue: #1f4ed8;
            --secondary-blue: #2563eb;
            --light-blue: #eaf2ff;
            --white: #ffffff;
            --text-dark: #1e293b;
            --text-muted: #64748b;
            --border-light: #e2e8f0;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;

            /* Dual Color Background */
            background: linear-gradient(
                135deg,
                #ffffff 0%,
                #ffffff 45%,
                #eaf2ff 45%,
                #dbeafe 100%
            );
        }

        .error-container {
            width: 100%;
            max-width: 650px;
            background: var(--white);
            border-radius: 18px;
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.08);
            padding: 55px;
            text-align: center;
            position: relative;
            animation: fadeIn 0.4s ease-in-out;
        }

        .logo-wrapper {
            margin-bottom: 30px;
        }

        .logo-wrapper img {
            height: 75px;
            width: auto;
        }

        .error-code {
            font-size: 72px;
            font-weight: 700;
            color: var(--primary-blue);
            margin: 10px 0;
        }

        .error-title {
            font-size: 22px;
            font-weight: 600;
            color:red;
            margin-bottom: 15px;
        }

        .error-description {
            font-size: 16px;
            color:red;
            line-height: 1.6;
            margin-bottom: 30px;
        }

        .btn-primary {
            background: var(--primary-blue);
            color: #fff;
            padding: 12px 28px;
            text-decoration: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            transition: 0.3s ease;
            display: inline-block;
        }

        .btn-primary:hover {
            background: var(--secondary-blue);
        }

        .error-ref {
            margin-top: 25px;
            font-size: 11px;
            color: #94a3b8;
        }

        /* Technical Details Section */

        .error-technical {
            margin-top: 25px;
            text-align: left;
        }

        .toggle-details {
            background: none;
            border: none;
            color: var(--primary-blue);
            font-size: 13px;
            font-weight: 500;
            cursor: pointer;
            padding: 0;
        }

        .toggle-details:hover {
            text-decoration: underline;
        }

        .technical-box {
            margin-top: 12px;
            background: #f8fafc;
            border: 1px solid var(--border-light);
            border-radius: 8px;
            padding: 15px;
            font-size: 12px;
            color: #334155;
            max-height: 200px;
            overflow-y: auto;
            display: none;
            white-space: pre-wrap;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 600px) {
            .error-container {
                margin: 20px;
                padding: 35px;
            }

            .error-code {
                font-size: 55px;
            }
        }
    </style>
</head>

<body>

<div class="error-container">

    <!-- LOGO -->
    <div class="logo-wrapper">
        <img src="/helveticus/images/main.jpg" alt="Company Logo">
    </div>
<div class="logo-wrapper">
        <img src="/helveticus/images/warning1.jpg" alt="Company Logo">
    </div>
    <!-- TITLE -->
    <div class="error-title">
        ERROR
    </div>

    <!-- DESCRIPTION -->
  <div class="error-description">
    We encountered an unexpected issue while processing your request.
    Please reach out to the Pangun Support Team for assistance.
</div>

    <!-- BUTTON -->
    <a href="<@ofbizUrl>main</@ofbizUrl>" class="btn-primary">
        Return to Dashboard
    </a>

    <!-- TECHNICAL DETAILS -->
    <#if request.getAttribute("_ERROR_MESSAGE_")?has_content>
        <div class="error-technical">

            <button class="toggle-details" onclick="toggleErrorDetails()">
                Show Technical Details
            </button>

            <div id="technicalDetails" class="technical-box">
${request.getAttribute("_ERROR_MESSAGE_")}
            </div>

        </div>
    </#if>

    <!-- REFERENCE -->
    <div class="error-ref">
        Reference ID: ${.now?long}
    </div>

</div>

<script>
function toggleErrorDetails() {
    var box = document.getElementById("technicalDetails");
    if (box.style.display === "none" || box.style.display === "") {
        box.style.display = "block";
    } else {
        box.style.display = "none";
    }
}
</script>

</body>
</html>