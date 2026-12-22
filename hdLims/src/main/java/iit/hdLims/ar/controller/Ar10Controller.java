package iit.hdLims.ar.controller;

import iit.hdLims.ar.service.Ar10Service;
import iit.hdLims.ar.vo.ArItmVO;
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
public class Ar10Controller {

	@Autowired
	private Ar10Service ar10Service;

	@RequestMapping("/ar/ar1001M.lims")
	public String ar1001M(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar1001M";
	}

	/**
	 * @Method selectListReq
	 * @Date 2016. 5. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 항목 목록(항목 그룹)
	 * @return List<ArReqVO>
	 */
	@RequestMapping(value="ar10/selectListInputItmGrp.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArItmVO> selectListInputItmGrp(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("labDeptCd", session.getLabDeptCd());
		return ar10Service.selectListInputItmGrp(egovMap);
	}

	/**
	 * @Method selectListInputSmpItm
	 * @Date 2016. 5. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 결과입력 시험항목(시료_항목별)
	 * @return List<ArItmVO>
	 */
	@RequestMapping(value="ar10/selectListInputSmpItm.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArItmVO> selectListInputSmpItm(HttpServletRequest request, @RequestBody ArItmVO arItmVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arItmVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("labDeptCd", session.getLabDeptCd());
		return ar10Service.selectListInputSmpItm(egovMap);
	}
}
