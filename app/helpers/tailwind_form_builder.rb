class TailwindFormBuilder < ActionView::Helpers::FormBuilder

  def text_field(method, label_text: nil, **options)
    field_wrapper(method, label_text: label_text) do
      super(method, merge_input_options(method, options))
    end
  end

  def password_field(method, label_text: nil, **options)
    field_wrapper(method, label_text: label_text) do
      super(method, merge_input_options(method, options))
    end
  end

  def email_field(method, label_text: nil, **options)
    field_wrapper(method, label_text: label_text) do
      super(method, merge_input_options(method, options))
    end
  end

  def textarea(method, label_text: nil, **options)
    field_wrapper(method, label_text: label_text) do
      super(method, merge_input_options(method, options))
    end
  end

  def checkbox(method, label_text: nil, **options)
    @template.content_tag(:div, class: "mb-4 flex items-center") do
      checkbox_html = super(method, options)
      label_html = label(method, label_text || method.to_s.humanize, class: "ml-2 block text-sm/6 text-gray-900")

      error_html = 
        if object.errors[method].any?
          @template.content_tag(:p, object.errors[method].first, class: "text-sm mt-1 text-red-600")
        else
          "".html_safe
        end

      checkbox_html + label_html + error_html
    end
  end
  
  def submit(value = nil, options = {}, &block)
    options[:class] = merge_class(options[:class], default_button_class)
    options[:type] ||= "submit"

    if block_given?
      @template.button_tag(options, &block)
    else
      label = value || default_submit_label
      @template.button_tag(label, options)
    end
  end

  private

  def field_wrapper(method, label_text: nil, &block)
    @template.content_tag(:div, class: "mb-4") do
      label_html = label(method, label_text || method.to_s.humanize, class: "block text-sm/6 font-medium text-gray-900")
      input_html = @template.capture(&block)
      error_html = errors_for(method)
      
      @template.safe_join([label_html, input_html, error_html].compact)
    end
  end

  def merge_input_options(method, options)
    base_classes = "block w-full rounded-md bg-white px-3 py-1.5 text-base text-gray-900 outline-1 -outline-offset-1 outline-gray-300 placeholder:text-gray-400 focus:outline-2 focus:-outline-offset-2 focus:outline-cyan-600 sm:text-sm/6"
    error_classes = object_has_errors?(method) ? error_input_classes : ""

    options[:class] = [base_classes, error_classes, options[:class]].compact.join(" ")
    options
  end

  def merge_class(existing_class, new_class)
    [existing_class, new_class].compact.join(" ")
  end

  def object_has_errors?(method)
    object.respond_to?(:errors) && object.errors[method].present?
  end

  def errors_for(method)
    return unless object_has_errors?(method)

    messages = object.errors[method].join(", ")
    @template.content_tag(:p, messages, class: "text-sm mt-1 text-red-600")
  end

  def default_button_class
    "inline-flex items-center justify-center rounded-md bg-cyan-600 px-4 py-2 text-sm " \
    "font-semibold text-white shadow-sm hover:bg-cyan-700 " \
    "focus-visible:outline focus-visible:outline-2 " \
    "focus-visible:outline-offset-2 focus-visible:outline-cyan-600"
  end

  def error_input_classes
    "border-red-500 text-red-900 placeholder-red-300 " \
      "focus:border-red-500 focus:ring-red-500"
  end

  def default_submit_label
    "Save"
  end
end