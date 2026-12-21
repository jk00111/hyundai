package iit.hdLims.mn.controller;

import iit.hdLims.mn.service.LgService;
import iit.hdLims.mn.vo.MessageVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.JsonTextView;
import iit.hdLims.util.SessionCheck;

import java.net.InetAddress;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import sun.misc.BASE64Encoder;

@Controller
public class LgController {

	private static final Logger log = LogManager.getLogger();

	@Autowired
    private LgService lgService;

	/**
	 * 로그인 페이지 전환 처리
	 *
	 * @param
	 * @return page
	 * @throws Exception
	 */
	@RequestMapping("/login.lims")
	public String login(HttpServletRequest request, HttpServletResponse response, UserInfoVO userInfoVO, Model model) {
		model.addAttribute("message", userInfoVO.getMessage());
		return "mn/login";
	}

	/**
	 * 로그인 처리
	 *
	 * @param UserInfoVO, MessageVO
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/loginCheck.lims")
	public ModelAndView loginCheck(HttpServletRequest request, @ModelAttribute("userInfoVO") UserInfoVO userInfoVO, MessageVO messageVO, Model model) {
		BASE64Encoder encoder = new BASE64Encoder();
		HttpSession session = request.getSession(false);
		if(session != null){
			session.invalidate();
		}
		session = request.getSession(true);
		userInfoVO.setPassword(encoder.encode(userInfoVO.getPassword().getBytes())); // 비밀번호 Base64로 인코딩
		UserInfoVO vo = lgService.loginCheck(userInfoVO);
		if(vo != null && vo.getMessage().equals("LOGIN_SUCESS")){
			session.setAttribute("session", vo);
			session.setMaxInactiveInterval(60 * 60 * 12); //세션시간 1시간
		}
		messageVO.setMessage(vo.getMessage());
		model.addAttribute("resultData", messageVO);
		return new ModelAndView(new JsonTextView());
	}

	@RequestMapping("/grpWareLoginCheck.lims")
	public String grpWareLoginCheck(HttpServletRequest request, HttpServletResponse response, UserInfoVO userInfoVO, RedirectAttributes redirectAttributes) throws Exception {
		HttpSession session = request.getSession(false);
		if(session != null){
			session.invalidate();
		}
		session = request.getSession(true);
		UserInfoVO vo = lgService.groupWareLoginCheck(userInfoVO);
		if(vo != null && vo.getMessage().equals("LOGIN_SUCESS")){
			session.setAttribute("session", vo);
			session.setMaxInactiveInterval(60 * 60); //세션시간 1시간
			return "redirect:/main.lims";
		}else{
			redirectAttributes.addAttribute("message", "noUser");
			return "redirect:/login.lims";
		}
	}


	/**
	 * 로그아웃 처리
	 *
	 * @param UserInfoVO
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/logout.lims")
	public ModelAndView logout(HttpServletRequest request, Model model, UserInfoVO userInfoVO) throws Exception {
	//public String logout(HttpServletRequest request, Model model, UserInfoVO userInfoVO,RedirectAttributes redirectAttributes) throws Exception {

		UserInfoVO vo = SessionCheck.getSession(request);

		userInfoVO.setUserIp(InetAddress.getLocalHost().getHostAddress());
		userInfoVO.setUserId(vo.getUserId());

		//commonService.logout(vo);

		request.getSession().invalidate();
		model.addAttribute("resultData", "loginout");

		return new ModelAndView(new JsonTextView());
		//return "redirect:/login.lims";
		//redirectAttributes.addAttribute("message", "noUser");
		//return "redirect:/login.lims";

		//return "mn/login";
	}

}
