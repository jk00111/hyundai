package iit.hdwp.mb;

import java.util.List;

import iit.hdwp.cm.vo.MessageVO;
import iit.hdwp.mn.service.MnService;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.sc.service.Sc01Service;
import iit.hdwp.sc.vo.Sc01VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.JsonTextView;
import iit.hdwp.util.SessionCheck;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import sun.misc.BASE64Encoder;

@Controller
public class MbController {

	@Autowired
    private MnService mnService;

	@Autowired
	private Sc01Service sc01Service;

	private static final Logger log = LogManager.getLogger();

	/**
	 * 로그인 페이지 전환 처리(모바일)
	 *
	 * @param
	 * @return page
	 * @throws Exception
	 */
	@RequestMapping("/mbLogin.hdwp")
	public String loginM() {
		return "mb/mbLogin";
	}
	/**
	 * 등록1 페이지 전환 처리(모바일)
	 *
	 * @param
	 * @return page
	 * @throws Exception
	 */
	@RequestMapping("/mbSub01I.hdwp")
	public String mbSub01I() {
		return "mb/mbSub01I";
	}
	/**
	 * 등록2 페이지 전환 처리(모바일)
	 *
	 * @param Sc01VO
   	 * @return List<Sc01VO>
   	 * @throws Exception
   	 * @retrun List<Sc01VO>
	 */
	@RequestMapping("/mbSub02I.hdwp")
	public String mbSub02I(Sc01VO sc01VO, Model model) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
		//기본정보
		EgovMap map = sc01Service.selectMbChekLstInfo(egovMap);
		map.put("chekDt", egovMap.get("chekDt"));
		map.put("limsId", egovMap.get("limsId"));
		map.put("chekTyCd", egovMap.get("chekTyCd"));
		//점검유형에 따른 list
		map.put("list", sc01Service.selectCheckListItems(egovMap));
		List<Sc01VO> list2 = sc01Service.selectChekItmScoreCombo(egovMap);
		map.put("list2", list2);
		model.addAttribute("sc01VO", map);
		return "mb/mbSub02I";
	}
	/**
	 * 조회 페이지 전환 처리(모바일)
	 *
	 * @param
	 * @return page
	 * @throws Exception
	 */
	@RequestMapping("/mbSub01S.hdwp")
	public String mbSub01S(HttpServletRequest request, Sc01VO sc01VO, Model model) {
		return "mb/mbSub01S";
	}
	/**
	 * 상세보기 페이지 전환 처리(모바일)
	 *
	 * @param Sc01VO
   	 * @return Model
   	 * @throws Exception
   	 * @retrun Model
	 */
	@RequestMapping("/mbSub01D.hdwp")
	public String mbSub01D(Sc01VO sc01VO, Model model) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
		//기본정보
		Sc01VO vo = sc01Service.selectCheckListDetail(egovMap);
		EgovMap map = CommonUtil.voToEgovMap(vo);
		//점검유형에 따른 list
		map.put("list", sc01Service.selectTbHschk004HList(egovMap));
		//코드
		map.put("list2", sc01Service.selectChekItmScoreCombo(egovMap));
		map.put("viewType", egovMap.get("viewType"));
		map.put("saveType", egovMap.get("saveType"));
		model.addAttribute("sc01VO", map);

		String returnS = "mb/mbSub01D";
		if("U".equals(egovMap.get("saveType")))
			returnS = "mb/mbSub02I";
		else if("CU".equals(egovMap.get("saveType")))
			returnS = "mb/mbSub03I";
		return returnS;
	}
	/**
	 * 로그인 처리
	 *
	 * @param UserInfoVO, MessageVO
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/mbLoginCheck.hdwp")
	public ModelAndView loginCheck(HttpServletRequest request, @ModelAttribute("userInfoVO") UserInfoVO userInfoVO, MessageVO messageVO, Model model) throws Exception {
		BASE64Encoder encoder = new BASE64Encoder();

		//Base64 enc = new Base64();

		HttpSession session = null;

		userInfoVO.setPassword(encoder.encode(userInfoVO.getPassword().getBytes())); // 비밀번호 Base64로 인코딩
		userInfoVO.setLogMessage("MOBILE_CHECKLIST_LOGIN");
		UserInfoVO vo = mnService.loginCheck(userInfoVO);

		session = request.getSession();
		session.removeAttribute("session"); // 기본 세션 삭제
		session.setAttribute("session", vo);
		session.setMaxInactiveInterval(60 * 60); //세션시간 1시간
		messageVO.setMessage(vo.getMessage());

		model.addAttribute("resultData", messageVO);
		return new ModelAndView(new JsonTextView());
	}

	/**
	 * 메인 페이지 전환 처리
	 *
	 * @param request
	 * @return ModelAndView
	 * @throws Exception
	 */
	@RequestMapping("/mbMain.hdwp")
	public String main(HttpServletRequest request, Model model, UserInfoVO vo) {
		try {
			UserInfoVO userInfoVO = SessionCheck.getSession(request);
			EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
			map.put("sessionId", userInfoVO.getUserId());
			vo.setDeptCd(userInfoVO.getDeptCd());
			vo.setUserId(userInfoVO.getUserId());

			model.addAttribute("userVO", userInfoVO);
			model.addAttribute("mainInfoVO", mnService.selectMainInfo(map));
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "mb/mbMain";
	}
	/**
	 * 등록2 페이지 확정 처리(모바일)
	 *
	 * @param Sc01VO
   	 * @return int
   	 * @throws Exception
   	 * @retrun int
	 */
	@RequestMapping(value="/mbSub02ICompleteC.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int mbSub02ICompleteC(HttpServletRequest request, @RequestBody Sc01VO sc01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc01VO);
		//확정 버튼
		if("U".equals(egovMap.get("saveType"))) {
			sc01Service.sc0101IUpdate(egovMap);
		} else {
			sc01Service.sc0101IInsert(egovMap);
		}
		int returnVal = sc01Service.insertTbHschk008DConfirm(egovMap);
		return returnVal;
	}

}
