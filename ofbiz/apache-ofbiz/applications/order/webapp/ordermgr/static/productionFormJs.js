document.addEventListener('DOMContentLoaded', function () {
  $("a.smallSubmit:contains('Proceed without Rework')").click(function(e) {
    if (!confirm("This task has a rework quantity. Are you sure you want to proceed without rework?")) {
      e.preventDefault();
      return false;
    }
  });
});