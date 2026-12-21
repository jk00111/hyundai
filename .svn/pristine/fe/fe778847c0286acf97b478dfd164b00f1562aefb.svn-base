package iit.hdLims.ar.controller;

import iit.hdLims.ar.service.Ar17Service;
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
public class Ar17Controller {
	@Autowired
	private Ar17Service ar17Service;

	/**
	 * @Method ar1701M
	 * @Date 2022. 5. 26.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 성적서발행이력페이지 이동
	 * @return String
	 */
	@RequestMapping("/ar/ar1701M.lims")
	public String ar1701M(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar1701M";
	}

	/**
	 * @Method selectListReqReport
	 * @Date 2022. 5. 26.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 성적서 발행조회
	 * @return List<ArReqVO>
	 */
	@RequestMapping(value="ar17/selectListReqReport.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArReqVO> selectListReqReport(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		return ar17Service.selectListReqReport(egovMap);
	}
}
