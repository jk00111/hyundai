package iit.hdLims.sm.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.sm.service.Sm04Service;
import iit.hdLims.sm.vo.Sm04VO;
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
public class Sm04Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm04Service sm04Service;
	
   @RequestMapping(value="sm/sm04.lims")
    public String sm04() throws Exception {
        return "/sm/sm0401M";
    }
   
   	/**
  	 * 그룹코드조회
  	 */
	@RequestMapping("sm/selectComCode.lims")
	@ResponseBody
	public List<Sm04VO> selectComCode(HttpServletRequest request, Sm04VO sm04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sm04VO);
		return sm04Service.selectComCode(egovMap);
	}
	
	/**
  	 * 상세코드조회
  	 */
	@RequestMapping(value ="sm/selectComCodeDtl.lims", method = RequestMethod.POST)
	@ResponseBody
	public List<Sm04VO> selectComCodeDtl(HttpServletRequest request,@RequestBody Sm04VO sm04VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sm04VO);
		return sm04Service.selectComCodeDtl(egovMap);
	}
	
	/**
  	 * 그룹코드 저장
  	 */
	@RequestMapping(value ="sm/comCodeSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public EgovMap comCodeSave(HttpServletRequest request,@RequestBody EgovMap EgovMap) throws Exception {		
		sm04Service.comCodeSave(EgovMap);
		return EgovMap;
	}
	
	/**
  	 * 상세코드 저장
  	 */
	@RequestMapping(value ="sm/comCodeDtlSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public EgovMap comCodeDtlSave(HttpServletRequest request,@RequestBody EgovMap EgovMap) throws Exception {		
		sm04Service.comCodeDtlSave(EgovMap);
		return EgovMap;
	}
}
