<script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>

<style>
    .container {
      font-weight: 600;
      border: 1px solid #000;
      padding: 20px;
      max-width: auto;
      margin: auto;
      background: white;
      overflow: auto;
    }

    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      border-bottom: 2px solid #000;
      padding-bottom: 10px;
    }

    .header h1 {
      background: #0c2d7c;
      padding: 10px;
      color: white;
      margin: 0;
      height: 9rem;
      display: flex;
      align-items: center;
      flex-grow: 1;
    }

    .header-info {
      text-align: right;
      padding-left: 10px;
    }

    .footer {
      display: flex;
      justify-content: space-between;
      margin-top: 20px;
      font-size: 1.3rem;
    }

    input {
      border: 0px;
      margin-left: 1rem;
      padding: 1rem;
      border-bottom: 1px dashed black;
    }

    button {
      margin-top: 3rem;
      padding: 0.6rem 1.2rem;
      font-size: 1rem;
      background: #0c2d7c;
      color: white;
      border: none;
      cursor: pointer;
    }

    .grid-container {
      display: grid;
      grid-template-columns: minmax(4rem , 15rem) minmax(4rem , auto) minmax(4rem , auto) minmax(4rem , auto) minmax(4rem , 15rem);
      margin: auto;
      gap: 30px; 
      background-color: #fff;
      padding: 20px;
      border-radius: 10px;
      box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
      grid-template-areas: "lg-sb-lf tp-lf tp-md tp-rg lg-sb-rg"
                           "lg-sb-lf md-lf md-md md-rg lg-sb-rg"
                           "lg-sb-lf bt-lf bt-md bt-rg lg-sb-rg";
      position: relative; 
    }

    #lg-sb-lf{ grid-area: lg-sb-lf; }
    #tp-lf{ grid-area: tp-lf; }
    #tp-md{ grid-area: tp-md; }
    #tp-rg{ grid-area: tp-rg; }
    #lg-sb-rg{ grid-area: lg-sb-rg; }
    #md-lf{ grid-area: md-lf; }
    #md-md{ grid-area: md-md; }
    #md-rg{ grid-area: md-rg; }
    #bt-lf{ grid-area: bt-lf; }
    #bt-md{ grid-area: bt-md; }
    #bt-rg{ grid-area: bt-rg; }

    .box {
      background-color: white !important;
      display: flex;
      flex-direction: column;
      justify-content: flex-start;
      color: black;
      border: 4px solid #0c2d7c;
      font-weight: bold;
      border-radius: 8px;
      font-size: 1.2rem;
      letter-spacing: 1px;
      overflow-wrap: break-word;
      position: relative;
      z-index: 5;
    }

    .hexagon-container {
      grid-area: md-md;
      position: relative;
      width: 100%;
      height: 240px;
      display: flex;
      align-items: center;
      justify-content: center;
      z-index: 5;
    }

    .hexagon-svg {
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      z-index: -1;
    }

    .hexagon-inner {
      width: 60%;
      height: 60%;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      text-align: center;
      color: white;
      overflow: hidden;
    }

    .hexagon-inner h4 {
      margin: 0;
      font-size: 1.4rem;
    }

    .hexagon-inner .cell-editable {
      font-size: 1rem;
      line-height: 1.2;
      word-break: break-word;
    }

    td, th {
      border: 3px solid #0c2d7c;
      padding: 5px 2px;
      background-color: white;
    }

    table {
      font-size: 0.9rem;
      border-collapse: collapse;
      width: 100%;
    }

    #arrow-svg {
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      pointer-events: none;
      z-index: 1;
    }
</style>

<div id="printableContent">
  <div class="container">
    <header class="header">
        <h1 style="color:white;">Turtle Diagram</h1>
        <div class="header-info">
            <div>Ref No: <input id="docId" value="${(ramsOutputTitle.docId)!""}"/></div>
            <div>Rev No: <input id="revision" value="${(ramsOutputTitle.revision)!""}"/></div>
            <div style="margin-top:1rem;">Date: <input type="date" id="saveDate" value="${(ramsOutputTitle.date)!""}"/></div>
        </div>
    </header>

    <#list ramsOutputDetails as group>
      <div id="kpiDataDiv" style="display:none;">${(group.kpi)!""}</div>
  
      <div class="grid-container" id="mainGrid">
        <svg id="arrow-svg"></svg>

        <#-- Supplier Box -->
        <div class="box" style="justify-content:center;align-items:center;" id="lg-sb-lf">
            <h4 style="background:#4A6CF7;font-size:1.4rem;padding:1rem;color:white;border-radius:10px; width: 100%; text-align: center;">Supplier</h4>
            <div style="padding: 1rem;margin: 1rem 0rem;" class="cell-editable">${(group.supplier)!""}</div>
        </div>
        
        <div class="box" id="tp-lf">
          <h4 style="background:#4A6CF7;font-size:1.4rem;padding:1rem;margin-bottom:1rem;color:white;">Resources</h4>
          <ul>
            <#list (group.resources!"")?split(".") as item>
              <#if item?trim?has_content><li>&bull; ${item?trim}</li></#if>
            </#list>
          </ul>    
        </div>

        <#-- Other boxes (Risk, Personnel, Inputs, etc.) -->
        <div class="box" id="tp-md">
          <h4 style="background:#4A6CF7;font-size:1.4rem;padding:1rem;margin-bottom:1rem;color:white;">Risk</h4>
          <ul>
            <#list (group.risk!"")?split(".") as item>
              <#if item?trim?has_content><li>&bull; ${item?trim}</li></#if>
            </#list>
          </ul> 
        </div>

        <div class="box" id="tp-rg">
          <h4 style="background:#4A6CF7;font-size:1.4rem;padding:1rem;margin-bottom:1rem;color:white;">Personnel</h4>
          <ul>
            <#list (group.personnel!"")?split(".") as item>
              <#if item?trim?has_content><li>&bull; ${item?trim}</li></#if>
            </#list>
          </ul>
        </div>

        <div class="box" id="md-lf">
          <h4 style="background:#4A6CF7;font-size:1.4rem;padding:1rem;margin-bottom:1rem;color:white;">Inputs</h4>
          <ul>
            <#list (group.inputData!"")?split(".") as item>
              <#if item?trim?has_content><li>&bull; ${item?trim}</li></#if>
            </#list>
          </ul>
        </div>

        <div class="hexagon-container" id="md-md">
            <svg class="hexagon-svg" viewBox="0 0 100 100" preserveAspectRatio="none">
                <polygon points="25,0 75,0 100,50 75,100 25,100 0,50" fill="#284893" />
            </svg>
            <div class="hexagon-inner">
                <h4>Process</h4>
                <div class="cell-editable">${(group.process)!""}</div>
            </div>
        </div>

        <div class="box" id="md-rg">
          <h4 style="background:#4A6CF7;font-size:1.4rem;padding:1rem;margin-bottom:1rem;color:white;">Outputs</h4>
          <ul>
            <#list (group.outputData!"")?split(".") as item>
              <#if item?trim?has_content><li>&bull; ${item?trim}</li></#if>
            </#list>
          </ul>
        </div>

        <div class="box" id="bt-lf">
          <h4 style="background:#4A6CF7;font-size:1.4rem;padding:1rem;margin-bottom:1rem;color:white;">Content</h4>
          <ul>
            <#list (group.content!"")?split(".") as item>
              <#if item?trim?has_content><li>&bull; ${item?trim}</li></#if>
            </#list>
          </ul>
        </div>

        <div class="box" id="bt-md">
          <h4 style="background:#4A6CF7;font-size:1.4rem;padding:1rem;margin-bottom:1rem;color:white;">Opportunities</h4>
          <ul>
            <#list (group.oppurtunities!"")?split(".") as item>
              <#if item?trim?has_content><li>&bull; ${item?trim}</li></#if>
            </#list>
          </ul>
        </div>

        <div class="box" id="bt-rg" >
          <h4 style="background:#4A6CF7;font-size:1.4rem;padding:1rem;color:white;margin-bottom:1rem;">KPI's</h4>      
          <table id="kpiTable">
              <thead>
                  <tr><th>KPI</th><th>Target</th><th>Achieved</th><th>Period</th></tr>
              </thead>
              <tbody></tbody>
          </table>  
        </div>

        <div class="box" style="justify-content:center;align-items:center;" id="lg-sb-rg">
          <h4 style="background:#4A6CF7;font-size:1.4rem;padding:1rem;color:white;border-radius:10px; width: 100%; text-align: center;">Customer</h4>
          <div style="padding: 1rem;margin: 1rem 0rem;border: 3px solid white;" class="cell-editable">${(group.customer)!""}</div>
        </div>
      </div>
    </#list> 

    <footer class="footer">
        <div>Auditee:<input id="preparer" value="${(ramsOutputTitle.prepared)!""}"/></div>
        <div>Internal Auditor:<input id="previewer" value="${(ramsOutputTitle.previewer)!""}"/></div>
        <div>External Auditor:<input id="approver" value="${(ramsOutputTitle.approve)!""}"/></div>
    </footer>
  </div>
</div>

<button id="SaveBtn">Print PDF</button>

<script>
document.addEventListener('DOMContentLoaded', function () {
    const kpiDiv = document.getElementById("kpiDataDiv");
    if (kpiDiv) {
        let rawData = kpiDiv.innerText.trim();
        try {
            const data = JSON.parse(rawData);
            const tbody = document.querySelector("#kpiTable tbody");
            tbody.innerHTML = "";
            data.forEach(rowArray => {
                const row = document.createElement("tr");
                rowArray.forEach(cellData => {
                    const cell = document.createElement("td");
                    cell.classList.add("cell-editable");
                    cell.setAttribute("contenteditable", "true");
                    cell.textContent = cellData;
                    row.appendChild(cell);
                });
                tbody.appendChild(row);
            });
        } catch (e) { console.error("KPI Error"); }
    }

    function performDraw(doc, grid, svg) {
        if (!grid || !svg) return;
        svg.innerHTML = ""; 
        const gridRect = grid.getBoundingClientRect();
        svg.setAttribute("width", gridRect.width);
        svg.setAttribute("height", gridRect.height);
        svg.setAttribute("viewBox", `0 0 ${gridRect.width} ${gridRect.height}`);

        const defs = doc.createElementNS('http://www.w3.org/2000/svg', 'defs');
        const marker = doc.createElementNS('http://www.w3.org/2000/svg', 'marker');
        marker.setAttribute('id', 'arrowhead');
        marker.setAttribute('viewBox', '0 0 10 10');
        marker.setAttribute('refX', '8'); marker.setAttribute('refY', '5');
        marker.setAttribute('markerWidth', '6'); marker.setAttribute('markerHeight', '6');
        marker.setAttribute('orient', 'auto');
        const markerPath = doc.createElementNS('http://www.w3.org/2000/svg', 'path');
        markerPath.setAttribute('d', 'M 0 0 L 10 5 L 0 10 z');
        markerPath.setAttribute('fill', '#0c2d7c');
        marker.appendChild(markerPath); defs.appendChild(marker); svg.appendChild(defs);

        const connections = [
            { from: 'lg-sb-lf', to: 'md-md', fP: 'right', tP: 'left' },
            { from: 'md-lf', to: 'md-md', fP: 'right', tP: 'left' },
            { from: 'tp-lf', to: 'md-md', fP: 'bottom', tP: 'topLeft' },
            { from: 'tp-md', to: 'md-md', fP: 'bottom', tP: 'top' },
            { from: 'tp-rg', to: 'md-md', fP: 'bottom', tP: 'topRight' },
            { from: 'bt-lf', to: 'md-md', fP: 'top', tP: 'bottomLeft' },
            { from: 'bt-md', to: 'md-md', fP: 'top', tP: 'bottom' },
            { from: 'bt-rg', to: 'md-md', fP: 'top', tP: 'bottomRight' },
            { from: 'md-md', to: 'md-rg', fP: 'right', tP: 'left' },
            { from: 'md-md', to: 'lg-sb-rg', fP: 'right', tP: 'left' }
        ];

        const getPt = (el, p) => {
            const r = el.getBoundingClientRect();
            const rel = { t: r.top - gridRect.top, l: r.left - gridRect.left, w: r.width, h: r.height };
            switch(p) {
                case 'top': return { x: rel.l + rel.w/2, y: rel.t };
                case 'bottom': return { x: rel.l + rel.w/2, y: rel.t + rel.h };
                case 'left': return { x: rel.l, y: rel.t + rel.h/2 };
                case 'right': return { x: rel.l + rel.w, y: rel.t + rel.h/2 };
                case 'topLeft': return { x: rel.l + rel.w*0.25, y: rel.t };
                case 'topRight': return { x: rel.l + rel.w*0.75, y: rel.t };
                case 'bottomLeft': return { x: rel.l + rel.w*0.25, y: rel.t + rel.h };
                case 'bottomRight': return { x: rel.l + rel.w*0.75, y: rel.t + rel.h };
            }
        };

        connections.forEach(conn => {
            const fEl = doc.getElementById(conn.from);
            const tEl = doc.getElementById(conn.to);
            if (fEl && tEl) {
                const p1 = getPt(fEl, conn.fP);
                const p2 = getPt(tEl, conn.tP);
                const line = doc.createElementNS('http://www.w3.org/2000/svg', 'line');
                line.setAttribute('x1', p1.x); line.setAttribute('y1', p1.y);
                line.setAttribute('x2', p2.x); line.setAttribute('y2', p2.y);
                line.setAttribute('stroke', '#0c2d7c');
                line.setAttribute('stroke-width', '3');
                line.setAttribute('marker-end', 'url(#arrowhead)');
                svg.appendChild(line);
            }
        });
    }

    setTimeout(() => performDraw(document, document.getElementById('mainGrid'), document.getElementById('arrow-svg')), 300);

    document.getElementById("SaveBtn").addEventListener("click", function() {
        const element = document.getElementById("printableContent");
        const { jsPDF } = window.jspdf;

        html2canvas(element, { 
            scale: 2.5, 
            useCORS: true,
            backgroundColor: "#ffffff",
            onclone: (clonedDoc) => {
                const cGrid = clonedDoc.getElementById("mainGrid");
                const cSvg = clonedDoc.getElementById("arrow-svg");
                performDraw(clonedDoc, cGrid, cSvg);
            }
        }).then((canvas) => {
            const imgData = canvas.toDataURL("image/jpeg", 1.0);
            
            const imgWidth = canvas.width;
            const imgHeight = canvas.height;
            
            const pdfWidth = imgWidth * 0.264583 / 2.5; 
            const pdfHeight = imgHeight * 0.264583 / 2.5;

            const pdf = new jsPDF({
                orientation: pdfWidth > pdfHeight ? 'l' : 'p',
                unit: 'mm',
                format: [pdfWidth, pdfHeight]
            });

            pdf.addImage(imgData, "JPEG", 0, 0, pdfWidth, pdfHeight);
            pdf.save("turtle-diagram.pdf");
        });
    });
});
</script>
