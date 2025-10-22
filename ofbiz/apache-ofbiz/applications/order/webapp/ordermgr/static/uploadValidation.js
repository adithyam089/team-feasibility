document.addEventListener("DOMContentLoaded", function () {
  console.log("Upload validation script loaded.");

  const fileInput = document.querySelector("input[name='dataResourceName']");
  const form = document.forms["AddCustRequestContent"];
  if (!fileInput || !form) {
    console.log("⚠️ File input or form not found in DOM.");
    return;
  }

  fileInput.setAttribute("multiple", "multiple");
  fileInput.style.display = "inline-block";

  // Container to display selected files
  const fileListContainer = document.createElement("div");
  fileListContainer.id = "fileListContainer";
  fileInput.parentNode.insertBefore(fileListContainer, fileInput.nextSibling);

  // Container for hidden MIME type inputs
  const mimeContainer = document.createElement("div");
  mimeContainer.style.display = "none"; // hidden
  form.appendChild(mimeContainer);

  let selectedFiles = [];

  const allowedTypes = [
    "image/png",
    "image/jpeg",
    "image/jpg",
    "image/pjpeg",
    "application/pdf",
    "application/msword",
    "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
    "application/vnd.ms-excel",
    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
  ];

  const mimeMapping = {
    "application/pdf": "application/pdf",
    "application/msword": "application/msword",
    "application/vnd.openxmlformats-officedocument.wordprocessingml.document":
      "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
    "application/vnd.ms-excel": "application/vnd.ms-excel",
    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet":
      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
    "image/png": "image/png",
    "image/jpeg": "image/jpeg",
    "image/jpg": "image/jpeg",
    "image/pjpeg": "image/jpeg"
  };

  const maxSizeMB = 1;
  const alphaNumPattern = /^[A-Za-z0-9 ]+$/;

  function updateFileInput() {
    fileListContainer.innerHTML = "";
    mimeContainer.innerHTML = "";

    selectedFiles.forEach((file, index) => {
      const fileDiv = document.createElement("div");
      fileDiv.style.margin = "5px 0";
      fileDiv.style.display = "flex";
      fileDiv.style.alignItems = "center";
      fileDiv.style.gap = "10px";

      const fileName = document.createElement("span");
      fileName.textContent = file.name;

      // 🔹 View button
      const viewBtn = document.createElement("button");
      viewBtn.type = "button";
      viewBtn.textContent = "View";
      viewBtn.style.backgroundColor = "#071876ff";
      viewBtn.style.color = "#fff";
      viewBtn.style.border = "none";
      viewBtn.style.padding = "5px 12px";
      viewBtn.style.borderRadius = "12px";
      viewBtn.style.cursor = "pointer";
      viewBtn.style.fontWeight = "bold";

      viewBtn.addEventListener("click", () => {
        const fileURL = URL.createObjectURL(file);
        window.open(fileURL, "_blank");
        console.log(`Opened preview for: ${file.name}`);
      });

      // 🔹 Remove button
      const removeBtn = document.createElement("button");
      removeBtn.type = "button";
      removeBtn.textContent = "Remove";
      removeBtn.style.backgroundColor = "#071876ff";
      removeBtn.style.color = "#fff";
      removeBtn.style.border = "none";
      removeBtn.style.padding = "5px 12px";
      removeBtn.style.borderRadius = "12px";
      removeBtn.style.cursor = "pointer";
      removeBtn.style.fontWeight = "bold";

      removeBtn.addEventListener("click", () => {
        selectedFiles.splice(index, 1);
        fileDiv.remove();

        const hiddenInput = mimeContainer.querySelector(`input[data-index="${index}"]`);
        if (hiddenInput) hiddenInput.remove();

        Array.from(mimeContainer.children).forEach((inp, i) => inp.setAttribute("data-index", i));

        const dataTransfer = new DataTransfer();
        selectedFiles.forEach(f => dataTransfer.items.add(f));
        fileInput.files = dataTransfer.files;

        console.log("Updated queue after removal:");
        selectedFiles.forEach(f => console.log(`- ${f.name}, MIME type: ${mimeMapping[f.type] || f.type}`));
      });

      fileDiv.appendChild(fileName);
      fileDiv.appendChild(viewBtn);
      fileDiv.appendChild(removeBtn);
      fileListContainer.appendChild(fileDiv);

      // Hidden MIME input
      const hiddenMime = document.createElement("input");
      hiddenMime.type = "hidden";
      hiddenMime.name = "mimeTypeId";
      hiddenMime.value = mimeMapping[file.type] || "";
      hiddenMime.setAttribute("data-index", index);
      mimeContainer.appendChild(hiddenMime);
    });

    const dataTransfer = new DataTransfer();
    selectedFiles.forEach(f => dataTransfer.items.add(f));
    fileInput.files = dataTransfer.files;

    console.log("Current file queue:");
    selectedFiles.forEach(f => console.log(`- ${f.name}, MIME type: ${mimeMapping[f.type] || f.type}`));
  }

  fileInput.addEventListener("change", function () {
    const newFiles = Array.from(this.files);
    if (newFiles.length === 0) return;

    const invalidFiles = [];

    for (const file of newFiles) {
      if (file.size > maxSizeMB * 1024 * 1024) {
        invalidFiles.push(`${file.name} — exceeds ${maxSizeMB} MB`);
        continue;
      }

      if (!allowedTypes.includes(file.type)) {
        invalidFiles.push(`${file.name} — invalid type (${file.type})`);
        continue;
      }

      const baseName = file.name.split(/[/\\]/).pop();
      const nameWithoutExt = baseName.replace(/\.[^/.]+$/, "");
      if (!alphaNumPattern.test(nameWithoutExt)) {
        invalidFiles.push(`${file.name} — invalid name (only letters, numbers, spaces)`);
        continue;
      }

      if (!selectedFiles.some(f => f.name === file.name && f.size === file.size)) {
        selectedFiles.push(file);
        console.log(`Added file: ${file.name}, MIME type: ${mimeMapping[file.type] || file.type}`);
      }
    }

    if (invalidFiles.length > 0) {
      alert(
        "Some files are invalid:\n\n" +
          invalidFiles.join("\n") +
          `\n\nAllowed: PNG, JPG, JPEG, PDF, DOC, DOCX, XLS, XLSX | Max Size: ${maxSizeMB} MB\nName: only letters, numbers, and spaces`
      );
    }

    updateFileInput();
  });

  form.addEventListener("submit", function (e) {
    if (!fileInput.files.length) {
      e.preventDefault();
      alert("Please select at least one file to upload.");
      console.log("❌ Form submission blocked — no file selected.");
    }
  });
});


