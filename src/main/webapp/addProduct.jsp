<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Add Product</title>
  <meta name="viewport" content="width=device-width,initial-scale=1">

  <!-- Bootstrap 5 CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-..." crossorigin="anonymous">

  <!-- Custom theme & style -->
  <style>
    :root {
      --brand-gradient: linear-gradient(135deg, #7f5af0 0%, #21c8f6 75%);
      --card-bg: #1d2333;
      --input-bg: #2a304b;
      --radius: 1rem;
      --shadow: 0 30px 80px -10px rgba(127, 90, 240, 0.35);
    }

    * { box-sizing: border-box; }
    body {
      background: radial-gradient(circle at 25% 35%, #0f1125, #0a0e1f 80%);
      min-height: 100vh;
      font-family: system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
      color: #e1e8ff;
      padding: 2rem 0;
    }

    .form-card {
      background: var(--card-bg);
      border-radius: var(--radius);
      padding: 2.5rem 2rem 2rem;
      position: relative;
      overflow: hidden;
      box-shadow: var(--shadow);
      border: 1px solid rgba(255,255,255,0.03);
    }

    .form-card::before {
      content: "";
      position: absolute;
      top: -80px;
      right: -120px;
      width: 260px;
      height: 260px;
      background: rgba(255,255,255,0.035);
      border-radius: 50%;
      filter: blur(50px);
    }

    .brand-badge {
      display: inline-block;
      padding: .35rem .9rem;
      background: var(--brand-gradient);
      border-radius: 40px;
      color: #fff;
      font-weight: 600;
      font-size: .75rem;
      letter-spacing: .9px;
      margin-bottom: .5rem;
    }

    .form-title {
      font-size: 2rem;
      font-weight: 700;
      margin: 0;
      line-height: 1.1;
    }

    .sub-title {
      color: #b0bff7;
      font-size: .875rem;
      margin-top: .25rem;
    }

    .divider {
      width: 80px;
      height: 4px;
      background: var(--brand-gradient);
      border-radius: 2px;
      margin: 1rem 0 1.5rem;
    }

    .form-control {
      background: var(--input-bg);
      border: 1px solid rgba(255,255,255,0.08);
      color: #eceffe;
      border-radius: .75rem;
      padding: .9rem 1rem;
    }

    .form-control:focus {
      outline: none;
      border-color: #a78bfa;
      box-shadow: 0 0 0 3px rgba(127, 90, 240, 0.35);
      background: #343c6f;
    }

    .input-group-text {
      background: rgba(255,255,255,0.05);
      border: none;
      border-radius: .75rem 0 0 .75rem;
      color: #cdd6ff;
      font-weight: 600;
    }

    .btn-primary {
      background: var(--brand-gradient);
      border: none;
      padding: .85rem 1.8rem;
      font-weight: 600;
      border-radius: .75rem;
      box-shadow: 0 18px 50px -10px rgba(127, 90, 240, 0.5);
      transition: transform .2s ease;
    }

    .btn-primary:hover {
      filter: brightness(1.05);
      transform: translateY(-1px);
    }

    .small-note {
      font-size: .75rem;
      color: #8ea5ff;
    }

    .footer-text {
      font-size: .65rem;
      color: #8ea5ff;
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="row justify-content-center">
      <div class="col-xl-6 col-lg-7 col-md-9">
        <div class="form-card">
          <div class="mb-3">
            <div class="brand-badge">NEW PRODUCT</div>
            <h1 class="form-title">Add Product</h1>
            <div class="sub-title">Enter the details below to register a new product in inventory.</div>
            <div class="divider"></div>
          </div>

          <!-- Replace action with actual endpoint (e.g., a servlet mapping) -->
          <form action="addproductmservlet" method="post" novalidate class="needs-validation">
            <!-- Optional: CSRF token placeholder -->
            <!-- <input type="hidden" name="csrf_token" value="${csrfToken}"> -->

            <div class="mb-4">
              <label for="productName" class="form-label">Product Name</label>
              <input type="text" name="productName" id="productName" required
                     class="form-control" placeholder="e.g., Wireless Headset">
              <div class="invalid-feedback">Please provide a product name.</div>
            </div>

            <div class="mb-4">
              <label for="category" class="form-label">Category</label>
              <input type="text" name="category" id="category" required
                     class="form-control" placeholder="e.g., Accessories">
              <div class="invalid-feedback">Category is required.</div>
            </div>

            <div class="row g-3 mb-4">
              <div class="col-md-6">
                <label for="price" class="form-label">Price</label>
                <div class="input-group">
                  <span class="input-group-text">$</span>
                  <input type="number" name="price" id="price" required min="0" step="0.01"
                         class="form-control" placeholder="0.00">
                  <div class="invalid-feedback">Valid price is required.</div>
                </div>
              </div>
              <div class="col-md-6">
                <label for="quantity" class="form-label">Quantity</label>
                <input type="number" name="quantity" id="quantity" required min="0"
                       class="form-control" placeholder="e.g., 15">
                <div class="invalid-feedback">Quantity must be 0 or more.</div>
              </div>
            </div>

            <div class="d-flex justify-content-between align-items-center">
              <div class="small-note">All fields are mandatory.</div>
              <button type="submit" class="btn btn-primary">Submit Product</button>
            </div>
          </form>

          <div class="mt-4 text-center footer-text">
            &copy; <%= java.time.Year.now() %> Inventory Management
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS bundle -->
  
</body>
</html>
