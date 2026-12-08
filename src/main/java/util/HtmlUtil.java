package util;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;

public class HtmlUtil {

    public static String esc(Object valor) {
        if (valor == null) {
            return "";
        }
        return String.valueOf(valor)
                .replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }

    public static String url(Object valor) {
        if (valor == null) {
            return "";
        }
        try {
            return URLEncoder.encode(String.valueOf(valor), "UTF-8");
        } catch (UnsupportedEncodingException e) {
            return "";
        }
    }
}