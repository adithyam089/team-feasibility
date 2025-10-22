/*
Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements.  See the NOTICE file
distributed with this work for additional information
regarding copyright ownership.  The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License.  You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.
*/
document.addEventListener("DOMContentLoaded", function() {
            let forms = document.querySelectorAll(".auto-submit");
            let index = 0;
            console.log(forms);
            console.log(forms.length);
            function submitNextForm() {
                if (index < forms.length) {
                    forms[index].submit();
                    index++;
                    console.log(forms)
                    setTimeout(submitNextForm, 1000); // Delay to avoid conflicts
                }
            }

            submitNextForm(); // Start submitting forms
             const traceLink = Array.from(document.querySelectorAll("a"))
        .find(a => a.textContent.trim() === "Trace");

    if (!traceLink) {
        console.warn("Trace menu link not found in DOM.");
        return;
    }

    // Prevent default navigation
    traceLink.setAttribute("href", "javascript:void(0);");

    // Bind your JS function to the click event
    traceLink.addEventListener("click", function (e) {
        e.preventDefault();
        openTracePopup(); // Call your JS function
    });

    console.log("✅ Trace menu link bound to openTracePopup()");
        });

