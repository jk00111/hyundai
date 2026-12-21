package iit.hdLims.ar.controller;

import iit.hdLims.ar.service.Ar13Service;
import iit.hdLims.ar.vo.ArApprVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import java.util.List;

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
public class Ar13Controller {

	@Autowired
	private Ar13Service ar13Service;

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
	@RequestMapping("/ar/ar1301M.lims")
	public String ar1301M(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar1301M";
	}

	@RequestMapping(value="ar/ar1301P.lims")
    public String ar1301P(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		model.addAttribute("arReqVO", arReqVO);
		return "/ar/pop/ar1301P";
    }

	/**
	 * @Method selectListInputReq
	 * @Date 2016. 5. 19.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과승인 의뢰 목록
	 * @return List<ArReqVO>
	 */
	@RequestMapping(value="ar13/selectListApprReq.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArReqVO> selectListInputReq(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		return ar13Service.selectListApprReq(egovMap);
	}

	/**
	 * @Method selectListRstApprDtl
	 * @Date 2016. 5. 19.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과승인 상세 목록
	 * @return List<ArApprVO>
	 */
	@RequestMapping(value="ar13/selectListRstApprDtl.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArApprVO> selectListRstApprDtl(HttpServletRequest request, ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		return ar13Service.selectListRstApprDtl(egovMap);
	}

	/**
	 * @Method saveInputReqSum
	 * @Date 2016. 5. 20.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 시험결과 승인
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar13/updateRstAppr.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO updateRstAppr(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("chngId", session.getUserId());
		egovMap.put("userCd", session.getUserCd());
		int rValue = ar13Service.updateRstAppr(egovMap);
		if(rValue > 0)
			arReqVO.setMessage("SUCESS");
		else
			arReqVO.setMessage("FAIL");
		return arReqVO;
	}

	/**
	 * @Method updateRstAllAppr
	 * @Date 2016. 5. 20.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 일괄승인
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar13/updateRstAllAppr.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArApprVO updateRstAllAppr(HttpServletRequest request, @RequestBody ArApprVO apprVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(apprVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("chngId", session.getUserId());
		egovMap.put("userCd", session.getUserCd());
		ar13Service.updateRstAllAppr(egovMap);
		apprVO.setMessage("SUCESS");
		return apprVO;
	}

}
