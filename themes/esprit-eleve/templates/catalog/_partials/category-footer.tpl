
{if isset($category.additional_description) && !empty($category.additional_description)}
    <div class="category-footer">
        <div class="wysiwyg">
            {$category.additional_description nofilter}
        </div>
    </div>
{/if}