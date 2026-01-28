<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Countries Management</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;900&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(to bottom, #0a0e27 0%, #1a1d3e 50%, #0f1729 100%);
            color: #e0e7ff;
            min-height: 100vh;
            padding: 40px 20px;
            position: relative;
            overflow-x: hidden;
        }

        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background:
                    radial-gradient(circle at 20% 50%, rgba(120, 119, 198, 0.1) 0%, transparent 50%),
                    radial-gradient(circle at 80% 80%, rgba(255, 71, 168, 0.1) 0%, transparent 50%);
            pointer-events: none;
            z-index: 0;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        /* Header */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
            flex-wrap: wrap;
            gap: 20px;
        }

        .back-link {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: color 0.3s;
            font-size: 1.1em;
        }

        .back-link:hover {
            color: #764ba2;
        }

        h1 {
            font-size: 3em;
            font-weight: 900;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: -1px;
            margin-bottom: 10px;
        }

        .count-badge {
            background: rgba(102, 126, 234, 0.2);
            color: #667eea;
            padding: 8px 20px;
            border-radius: 20px;
            font-size: 0.9em;
            font-weight: 700;
            display: inline-block;
            border: 1px solid rgba(102, 126, 234, 0.3);
            margin-left: 15px;
        }

        /* Add Form */
        .add-form {
            background: rgba(30, 41, 59, 0.6);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(120, 119, 198, 0.2);
            padding: 30px;
            border-radius: 20px;
            margin-bottom: 40px;
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.3);
        }

        .add-form h2 {
            color: #f1f5f9;
            margin-bottom: 25px;
            font-size: 1.5em;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .form-row {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
            align-items: flex-end;
        }

        .form-group {
            flex: 1;
            min-width: 250px;
        }

        .form-group label {
            display: block;
            margin-bottom: 10px;
            color: #a5b4fc;
            font-weight: 600;
            font-size: 0.95em;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .form-group input {
            width: 100%;
            padding: 14px 18px;
            background: rgba(15, 23, 42, 0.8);
            border: 2px solid rgba(120, 119, 198, 0.3);
            border-radius: 12px;
            color: #e0e7ff;
            font-size: 1em;
            font-family: 'Inter', sans-serif;
            transition: all 0.3s;
        }

        .form-group input::placeholder {
            color: #64748b;
        }

        .form-group input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 20px rgba(102, 126, 234, 0.3);
            background: rgba(15, 23, 42, 0.95);
        }

        /* Buttons */
        .btn {
            padding: 14px 32px;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            font-weight: 700;
            font-size: 1em;
            transition: all 0.3s;
            font-family: 'Inter', sans-serif;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 25px rgba(102, 126, 234, 0.6);
        }

        .btn-small {
            padding: 8px 16px;
            font-size: 0.85em;
        }

        .btn-edit {
            background: #10b981;
            color: white;
        }

        .btn-edit:hover {
            background: #059669;
            transform: translateY(-1px);
        }

        .btn-delete {
            background: #ef4444;
            color: white;
        }

        .btn-delete:hover {
            background: #dc2626;
            transform: translateY(-1px);
        }

        .btn-cancel {
            background: #6b7280;
            color: white;
        }

        .btn-cancel:hover {
            background: #4b5563;
        }

        /* Table */
        .table-container {
            background: rgba(30, 41, 59, 0.6);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(120, 119, 198, 0.2);
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.3);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        th {
            padding: 18px 20px;
            text-align: left;
            font-weight: 700;
            text-transform: uppercase;
            font-size: 0.85em;
            letter-spacing: 1px;
            color: white;
        }

        td {
            padding: 18px 20px;
            border-bottom: 1px solid rgba(120, 119, 198, 0.1);
            color: #e0e7ff;
        }

        tbody tr {
            transition: all 0.3s;
        }

        tbody tr:hover {
            background: rgba(102, 126, 234, 0.1);
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        /* Edit Mode */
        .edit-mode-row {
            background: rgba(102, 126, 234, 0.15) !important;
        }

        .edit-mode-row input {
            padding: 10px 14px;
            background: rgba(15, 23, 42, 0.9);
            border: 2px solid #667eea;
            border-radius: 8px;
            color: #e0e7ff;
            font-size: 0.95em;
            width: 100%;
            font-family: 'Inter', sans-serif;
        }

        .edit-mode-row input:focus {
            outline: none;
            box-shadow: 0 0 15px rgba(102, 126, 234, 0.4);
        }

        .actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        /* No Data */
        .no-data {
            text-align: center;
            padding: 80px 20px;
        }

        .no-data svg {
            width: 100px;
            height: 100px;
            stroke: #475569;
            margin-bottom: 20px;
            opacity: 0.5;
        }

        .no-data h3 {
            color: #cbd5e1;
            margin-bottom: 10px;
            font-size: 1.8em;
            font-weight: 700;
        }

        .no-data p {
            color: #64748b;
            font-size: 1.1em;
        }

        /* Responsive */
        @media (max-width: 768px) {
            h1 {
                font-size: 2em;
            }

            .form-row {
                flex-direction: column;
            }

            .form-group {
                min-width: 100%;
            }

            table {
                font-size: 0.9em;
            }

            th, td {
                padding: 12px;
            }

            .actions {
                flex-direction: column;
            }

            .btn-small {
                width: 100%;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <a href="/" class="back-link">← Back to Home</a>

    <div class="page-header">
        <div>
            <h1>🌍 Countries Management</h1>
            <span class="count-badge">${countries?size} countries</span>
        </div>
    </div>

    <!-- Add New Country Form -->
    <div class="add-form">
        <h2>➕ Add New Country</h2>
        <form action="/countries/add" method="post">
            <div class="form-row">
                <div class="form-group">
                    <label for="name">Country Name *</label>
                    <input type="text" id="name" name="name" required placeholder="e.g., Philippines">
                </div>
                <div class="form-group">
                    <label for="language">Language *</label>
                    <input type="text" id="language" name="language" required placeholder="e.g., Filipino">
                </div>
                <div>
                    <button type="submit" class="btn btn-primary">Add Country</button>
                </div>
            </div>
        </form>
    </div>

    <!-- Countries Table -->
    <#if countries?? && (countries?size > 0)>
        <div class="table-container">
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Country Name</th>
                    <th>Language</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <#list countries as country>
                    <tr id="row-${country.id}">
                        <td>${country.id}</td>
                        <td>
                            <span class="view-mode">${country.name}</span>
                            <input type="text" class="edit-mode" style="display: none;" value="${country.name}" id="edit-name-${country.id}">
                        </td>
                        <td>
                            <span class="view-mode">${country.language}</span>
                            <input type="text" class="edit-mode" style="display: none;" value="${country.language}" id="edit-language-${country.id}">
                        </td>
                        <td>
                            <div class="actions">
                                <!-- View Mode Buttons -->
                                <button class="btn btn-small btn-edit view-mode" onclick="enableEdit(${country.id})">Edit</button>
                                <form action="/countries/delete/${country.id}" method="post" style="display: inline;" onsubmit="return confirm('Are you sure you want to delete ${country.name}?');">
                                    <button type="submit" class="btn btn-small btn-delete view-mode">Delete</button>
                                </form>

                                <!-- Edit Mode Buttons -->
                                <button class="btn btn-small btn-primary edit-mode" style="display: none;" onclick="saveEdit(${country.id})">Save</button>
                                <button class="btn btn-small btn-cancel edit-mode" style="display: none;" onclick="cancelEdit(${country.id}, '${country.name?js_string}', '${country.language?js_string}')">Cancel</button>
                            </div>
                        </td>
                    </tr>
                </#list>
                </tbody>
            </table>
        </div>
    <#else>
        <div class="no-data">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <circle cx="12" cy="12" r="10"/>
                <line x1="2" y1="12" x2="22" y2="12"/>
                <path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/>
            </svg>
            <h3>No Countries Found</h3>
            <p>Add your first country using the form above!</p>
        </div>
    </#if>
</div>

<script>
    function enableEdit(id) {
        const row = document.getElementById('row-' + id);
        row.classList.add('edit-mode-row');

        // Hide view mode elements
        row.querySelectorAll('.view-mode').forEach(el => el.style.display = 'none');

        // Show edit mode elements
        row.querySelectorAll('.edit-mode').forEach(el => el.style.display = 'inline-block');
    }

    function cancelEdit(id, originalName, originalLanguage) {
        const row = document.getElementById('row-' + id);
        row.classList.remove('edit-mode-row');

        // Reset input values
        document.getElementById('edit-name-' + id).value = originalName;
        document.getElementById('edit-language-' + id).value = originalLanguage;

        // Show view mode elements
        row.querySelectorAll('.view-mode').forEach(el => el.style.display = 'inline-block');

        // Hide edit mode elements
        row.querySelectorAll('.edit-mode').forEach(el => el.style.display = 'none');
    }

    function saveEdit(id) {
        const name = document.getElementById('edit-name-' + id).value;
        const language = document.getElementById('edit-language-' + id).value;

        if (!name || !language) {
            alert('Please fill in all fields');
            return;
        }

        // Create form and submit
        const form = document.createElement('form');
        form.method = 'POST';
        form.action = '/countries/edit/' + id;

        const nameInput = document.createElement('input');
        nameInput.type = 'hidden';
        nameInput.name = 'name';
        nameInput.value = name;

        const languageInput = document.createElement('input');
        languageInput.type = 'hidden';
        languageInput.name = 'language';
        languageInput.value = language;

        form.appendChild(nameInput);
        form.appendChild(languageInput);
        document.body.appendChild(form);
        form.submit();
    }
</script>
</body>
</html>
