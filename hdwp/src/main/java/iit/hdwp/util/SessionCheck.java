package iit.hdwp.util;

import iit.hdwp.mn.vo.UserInfoVO;

import java.io.PrintWriter;
import java.util.ArrayList;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.ModelAndViewDefiningException;
import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

import com.google.gson.Gson;

public class SessionCheck extends HandlerInterceptorAdapter {
	static final Logger log = LogManager.getLogger();

	/**
	 * 세션정보 체크
	 *
	 * @param request
	 * @return
	 */
	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
		String uri = request.getServletPath();
		ArrayList<String> u = new ArrayList<String>();

		u.add("/login.hdwp");
		u.add("/mbLogin.hdwp");
		u.add("/loginCheck.hdwp");
		u.add("/loginCheck2.hdwp");
		u.add("/mbLoginCheck.hdwp");
		u.add("/grpWareLoginCheck.hdwp");
		u.add("/imgView.hdwp");
		u.add("/accTermsPop.hdwp");
		u.add("/updateAccTerms.hdwp");
		u.add("/vrtlReqSaveTemp.hdwp");
		u.add("/lm/lm0101P.hdwp");
		u.add("/lm/selectListPrdBigOrder.hdwp");
		u.add("/lm/selectListKaPrdlstSe.hdwp");

		if (!u.contains(uri)) {
			if (request.getSession().getAttribute("session") == null) {
				log.debug("사용자 세션이 만료되었습니다.[noSession]");
				response.setContentType("text/html");
				response.setHeader("Cache-Control", "no-cache");
				response.setCharacterEncoding("UTF-8");

				String data = "";
				if ("XMLHttpRequest".equals(request.getHeader("x-requested-with"))) { // ajax
					if (request.getHeader("accept").contains("text/html")) { // html
						data = "noSession";
					} else { // json
						Gson gson = new Gson();
						data = gson.toJson("noSession");
					}
					PrintWriter writer = response.getWriter();
					writer.write(data);
					writer.close();
					return false;
				} else {
					String contentType = request.getHeader("content-type");
					if (contentType != null) {
						if (contentType.contains("multipart/form-data")) {
							Gson gson = new Gson();
							data = gson.toJson("noSession");

							PrintWriter writer = response.getWriter();
							writer.write(data);
							writer.close();
							return false;
						}
					} else {
						data = "mn/login";
						throw new ModelAndViewDefiningException(new ModelAndView(data));
						// return true; // 페이지 이동할때는 세션체크 하지 않음
					}
				}
			} else {
				return true;
			}
		}
		return true;
	}

	/**
	 * 세션정보 받아오기
	 *
	 * @param request
	 * @return
	 */
	public static UserInfoVO getSession(HttpServletRequest request) {
		return (UserInfoVO) request.getSession().getAttribute("session");
	}

	/*
	 * 사용자 IP
	 */
	public static String getUserIp(){
		HttpServletRequest request = ((ServletRequestAttributes) RequestContextHolder.currentRequestAttributes()).getRequest();
		String ip = request.getHeader("X-FORWARDED-FOR");
		if (ip == null) {
			ip = request.getRemoteAddr();
		}
		return ip;
	}


}
