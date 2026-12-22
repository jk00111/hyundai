package iit.hdLims.mg.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.mg.service.Mg08Service;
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
public class Mg08Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg08Service mg08Service;
	
	/**
	 * 직무마스터 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0801M.lims")
		public String mg0801() throws Exception {
			return "/mg/mg0801M";
		}
	 
	 /**
	 * 직무목록 조회
	 *
	 */
	 @RequestMapping("mg/rsfcMstSelect.lims")
	 @ResponseBody
	 public List<Mg01VO> rsfcMstSelect(HttpServletRequest request, Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg08Service.rsfcMstSelect(egovMap);
	 }
	 
	 /**
	 * 직무내역 저장
	 *
	 */
	@RequestMapping(value = "mg/rsfcDtlSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int rsfcDtlSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg08Service.rsfcDtlSave(egovMap);
	}
	
	 /**
	 * 직무내역 조회
	 *
	 */
	 @RequestMapping(value = "mg/rsfcDtlSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> rsfcDtlSelect(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg08Service.rsfcDtlSelect(egovMap);
	 }
}
