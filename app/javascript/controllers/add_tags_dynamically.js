addEventListener("turbo:load", function() {
  console.log("add_tags_dynamically.js loaded!!");

  const tagInput = document.getElementById("new-tag-input");
  const tagsDisplay = document.getElementById("tags-display");
  const hiddenTagsField = document.getElementById("hidden-tags");

  let tags = [];

  function renderTags() {
    tagsDisplay.innerHTML = "";

    tags.forEach((tag, index) => {
      const tagElement = document.createElement("span");
      tagElement.className = "tag";

      tagElement.innerHTML = `<span class="bg-neutral text-white p-1 rounded-sm">
        ${tag}</span>
        <span class="tag-close" style="cursor: pointer;" data-index="${index}">&times;</span>
      `;

      tagsDisplay.appendChild(tagElement);
    });

    hiddenTagsField.value = JSON.stringify(tags);
  }

  tagInput.addEventListener("keydown", (e) => {
    if (e.key === "Enter") {
      e.preventDefault();

      const value = tagInput.value.trim();
      if (value && !tags.includes(value)) {
        tags.push(value);
        renderTags();
      }
      tagInput.value = "";
    }
  });

  tagsDisplay.addEventListener("click", (e) => {
    if (e.target.classList.contains("tag-close")) {
      const index = e.target.dataset.index;
      tags.splice(index, 1);
      renderTags();
    }
  });
});
