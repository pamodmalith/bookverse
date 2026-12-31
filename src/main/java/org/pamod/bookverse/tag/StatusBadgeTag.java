package org.pamod.bookverse.tag;

import jakarta.servlet.jsp.JspException;
import jakarta.servlet.jsp.JspWriter;
import jakarta.servlet.jsp.tagext.TagSupport;
import java.io.IOException;

/**
 * Custom classic JSP tag that renders a Bootstrap status badge for book statuses,
 * reservation states, announcement priorities, and user roles.
 */
public class StatusBadgeTag extends TagSupport {

    private static final long serialVersionUID = 1L;

    private String status;

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public int doStartTag() throws JspException {
        String normalized = (status == null || status.isBlank())
                ? "UNKNOWN"
                : status.trim().toUpperCase();

        String cssClass = resolveBadgeClass(normalized);
        String safeLabel = escapeHtml(normalized);

        try {
            JspWriter out = pageContext.getOut();
            out.print("<span class=\"badge " + cssClass + "\">" + safeLabel + "</span>");
        } catch (IOException e) {
            throw new JspException("Failed to write status badge tag output.", e);
        }

        // Empty tag with no body content to evaluate
        return SKIP_BODY;
    }

    @Override
    public int doEndTag() throws JspException {
        // Continue evaluating the rest of the JSP page after this badge
        return EVAL_PAGE;
    }

    private String resolveBadgeClass(String normalized) {
        switch (normalized) {
            case "AVAILABLE":
                return "bg-success";
            case "RESERVED":
                return "bg-warning text-dark";
            case "BORROWED":
                return "bg-primary";
            case "RETURNED":
            case "NORMAL":
                return "bg-secondary";
            case "CANCELLED":
                return "bg-dark";
            case "IMPORTANT":
                return "bg-danger";
            case "MEMBER":
            case "LIBRARIAN":
                return "bg-info text-dark";
            default:
                return "bg-light text-dark border";
        }
    }

    private String escapeHtml(String value) {
        return value.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
}
