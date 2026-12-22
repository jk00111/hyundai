package iit.hdLims.ar.controller;

import iit.hdLims.ar.service.Ar12Service;
import iit.hdLims.ar.vo.ArReqCmtVO;
import iit.hdLims.ar.vo.ArReqVO;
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
public class Ar12Controller {

	@Autowired
	private Ar12Service ar12Service;

	/**
	 * @Method ar1201M
	 * @Date 2016. 5. 17.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시험결과 취헙 페이지 이동
	 * @return String
	 */
	@RequestMapping("/ar/ar1201M.lims")
	public String ar1201M(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar1201M";
	}

	/**
	 * @Method ar1201P
	 * @Date 2016. 5. 17.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석의견
	 * @return String
	 */
	@RequestMapping(value="ar/ar1201P.lims")
    public String ar1201P(HttpServletRequest request, Model model, ArReqCmtVO arReqCmtVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqCmtVO);
		ArReqCmtVO reqCmtVO = ar12Service.selectReqCmt(egovMap);
		//확인
		String chekRsfcSe = "";

		if(arReqCmtVO.getCmtSe() != null && (arReqCmtVO.getCmtSe().equals("2")||arReqCmtVO.getCmtSe().equals("5"))||arReqCmtVO.getCmtSe().equals("7")) {
			UserInfoVO session = SessionCheck.getSession(request);
			egovMap.put("userId", session.getUserId());
			chekRsfcSe = ar12Service.selectRsfcSe(egovMap);
		}
		model.addAttribute("rsfcSe", chekRsfcSe);
		model.addAttribute("reqCmtVO", reqCmtVO);
		model.addAttribute("reqNo", arReqCmtVO.getReqNo());
    	model.addAttribute("cmtSe", arReqCmtVO.getCmtSe());
    	model.addAttribute("apprSeq", arReqCmtVO.getApprSeq());
    	model.addAttribute("apprNo", arReqCmtVO.getApprNo());
    	model.addAttribute("apprId", arReqCmtVO.getApprId());
    	model.addAttribute("apprDtlCount", arReqCmtVO.getApprDtlCount());
    	model.addAttribute("reqJdg", arReqCmtVO.getReqJdg());
    	return "/ar/pop/ar1201P";
    }

	/**
	 * @Method saveReqCmt
	 * @Date 2016. 5. 17.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석의견 저장
	 * @return ArReqCmtVO
	 */
	@RequestMapping(value="/ar12/saveReqCmt.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqCmtVO saveReqCmt(HttpServletRequest request, @RequestBody ArReqCmtVO arReqCmtVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqCmtVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("chngId", session.getUserId());
		ar12Service.saveReqCmt(egovMap);
		arReqCmtVO.setMessage("SUCESS");
		return arReqCmtVO;
	}
	/**
	 * @Method saveReqCmt
	 * @Date 2016. 5. 17.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석의견/결재 저장
	 * @return ArReqCmtVO
	 */
	@RequestMapping(value="/ar12/saveReqCmtAppr.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqCmtVO saveReqCmtAppr(HttpServletRequest request, @RequestBody ArReqCmtVO arReqCmtVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqCmtVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("chngId", session.getUserId());
		egovMap.put("userCd", session.getUserCd());
		ar12Service.saveReqCmtAppr(egovMap);
		arReqCmtVO.setMessage("SUCESS");
		return arReqCmtVO;
	}

	/**
	 * @Method saveInputReq
	 * @Date 2016. 5. 17.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과취합 확인
	 * @return ArReqCmtVO
	 */
	@RequestMapping(value="/ar12/updateInputReqSum.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO saveInputReqSum(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("chngId", session.getUserId());
		ar12Service.updateInputReqSum(egovMap);
		arReqVO.setMessage("SUCESS");
		return arReqVO;
	}

	/**
	 * @Method rejectInputReqSum
	 * @Date 2016. 5. 17.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과취합 반려
	 * @return ArReqVO
	 */
	@RequestMapping(value="/ar12/rejectInputReqSum.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO rejectInputReqSum(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("chngId", session.getUserId());
		ar12Service.rejectInputReqSum(egovMap);
		arReqVO.setMessage("SUCESS");
		return arReqVO;
	}

}
