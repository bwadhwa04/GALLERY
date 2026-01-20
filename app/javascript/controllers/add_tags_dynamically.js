addEventListener("turbo:load", function() {
  console.log("add_tags_dynamically.js loaded!!");

  const tagInput = document.getElementById("new-tag-input");
  const tagsDisplay = document.getElementById("tags-display");
  const hiddenTagsField = document.getElementById("hidden-tags");
  const previous_tags = document.querySelectorAll(".previous_tag");

  let tags = [];

  function renderTags() {
    tagsDisplay.innerHTML = "";

    tags.forEach((tag, index) => {
      if(previous_tags) { index = index + previous_tags.length;}
      const tagElement = document.createElement("span");
      tagElement.className = "tag";

      tagElement.innerHTML = `<p><span class="bg-neutral text-white p-1 rounded-sm overflow-visible">${tag}
        <input type="text" class="hidden" id="album_tags_attributes_${index}_tag_name" name="album[tags_attributes][${index}][tag_name]" value="${tag}" /></span>
        <span class="tag-close" style="cursor: pointer;" data-index="${index-previous_tags.length}">&times;</span></p>
      `;

      tagsDisplay.appendChild(tagElement);
    });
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
