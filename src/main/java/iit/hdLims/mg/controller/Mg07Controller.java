package iit.hdLims.mg.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.mg.service.Mg07Service;
import iit.hdLims.mg.vo.Mg01VO;
import iit.hdLims.util.CommonUtil;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Mg07Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg07Service mg07Service;
	
	/**
	 * 직무인증 결재 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0701M.lims")
		public String mg0701() throws Exception {
			return "/mg/mg0701M";
		}
	 
	 /**
	 * 결재목록 조회
	 *
	 */
	 @RequestMapping(value = "mg/mgRscrRsfcSelectAppr.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> mgRscrRsfcSelectAppr(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg07Service.mgRscrRsfcSelectAppr(egovMap);
	 }
	 
	 /**
	 * 결재목록 조회(부재시)
	 *
	 */
	 @RequestMapping(value = "mg/mgRscrRsfcSelectApprOutY.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> mgRscrRsfcSelectApprOutY(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg07Service.mgRscrRsfcSelectApprOutY(egovMap);
	 }
	 
	 /**
	 * 승인
	 *
	 */
	@RequestMapping(value = "mg/mgRsfcApprUpdate.lims", method = RequestMethod.POST)
	@ResponseBody
	public int mgRsfcApprUpdate(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg07Service.mgRsfcApprUpdate(egovMap);
	}
	
	 /**
	 * 승인(대리자)
	 *
	 */
	@RequestMapping(value = "mg/mgRsfcApprUpdateOutY.lims", method = RequestMethod.POST)
	@ResponseBody
	public int mgRsfcApprUpdateOutY(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg07Service.mgRsfcApprUpdateOutY(egovMap);
	}
	
	 /**
	 * 승인 마지막완결 업데이트
	 *
	 */
	@RequestMapping(value = "mg/mgRsfcApprCplUpdate.lims", method = RequestMethod.POST)
	@ResponseBody
	public int mgRsfcApprCplUpdate(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg07Service.mgRsfcApprCplUpdate(egovMap);
	}
	
	 /**
	 * 반려
	 *
	 */
	@RequestMapping(value = "mg/mgRsfcApprBack2.lims", method = RequestMethod.POST)
	@ResponseBody
	public int mgRsfcApprBack2(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg07Service.mgRsfcApprBack2(egovMap);
	}
	 /**
	 * 반려(1차결재자)
	 *
	 */
	@RequestMapping(value = "mg/mgRsfcApprBack.lims", method = RequestMethod.POST)
	@ResponseBody
	public int mgRsfcApprBack(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg07Service.mgRsfcApprBack(egovMap);
	}
	
}
