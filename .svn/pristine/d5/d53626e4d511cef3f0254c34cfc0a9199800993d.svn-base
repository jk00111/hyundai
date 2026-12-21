package iit.hdLims.ar.controller;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import iit.hdLims.ar.service.Ar14Service;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.ar.vo.ArRptPubVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ar14Controller {

	@Autowired
	private Ar14Service ar14Service;

	/**
	 * @Method ar1401M
	 * @Date 2016. 5. 20.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 성적서발행페이지 이동
	 * @return String
	 */
	@RequestMapping("/ar/ar1401M.lims")
	public String ar1401M(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar1401M";
	}

	/**
	 * @Method selectListReqReport
	 * @Date 2016. 5. 20.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 성적서 발행조회
	 * @return List<ArReqVO>
	 */
	@RequestMapping(value="ar14/selectListReqReport.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArReqVO> selectListReqReport(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		return ar14Service.selectListReqReport(egovMap);
	}

	/**
	 * @Method ar1401P
	 * @Date 2022. 5. 26.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 성적서발행사유 팝업
	 * @return String
	 */
	@RequestMapping("ar/ar1401P.lims")
	public String ar1401P(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		UserInfoVO userVO = SessionCheck.getSession(request);

		SimpleDateFormat todayDt = new SimpleDateFormat("yyyy-MM-dd");
		String today = todayDt.format(new Date());

		model.addAttribute("sessionNm", userVO.getUserNm());
		model.addAttribute("today", today);
		model.addAttribute("reqNo", arReqVO.getReqNo());
		return "ar/pop/ar1401P";
	}

	/**
	 * @Method ar1401PSave
	 * @Date 2022. 5. 26.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 성적서발행사유 저장
	 * @return String
	 */
	@RequestMapping(value="ar/ar1401PSave.lims", method=RequestMethod.POST)
	@ResponseBody
	public int ar1401PSave(HttpServletRequest request, Model mode, @RequestBody ArRptPubVO vo) throws Exception {
		UserInfoVO userVO = SessionCheck.getSession(request);
		EgovMap egovMap = CommonUtil.voToEgovMap(vo);
		egovMap.put("userId", userVO.getUserId());
		return ar14Service.ar1401PSave(egovMap);
	}
}
