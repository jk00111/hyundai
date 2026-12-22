package iit.hdLims.im.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.im.service.Im04Service;
import iit.hdLims.im.vo.Im01VO;
import iit.hdLims.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Im04Controller {
	@Autowired
	private Im04Service im04Service;

	/**
	 * 중간점검 화면 이동
	 *
	 */
	 @RequestMapping(value="im/im0401M.lims")
	    public String im0401() throws Exception {
	    	return "/im/im0401M";
	    }
	 
	 /**
	 * 중간점검 결과저장
	 *
	 */
	@RequestMapping(value = "im/chckRstSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int chckRstSave(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im04Service.chckRstSave(egovMap);
	}
	
	/**
	 * 중간점검 저장
	 *
	 */
	@RequestMapping(value = "im/chckSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int chckSave(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im04Service.chckSave(egovMap);
	}
	
	/**
	 * 중간점검 수정
	 *
	 */
	@RequestMapping(value = "im/chckModify.lims", method = RequestMethod.POST)
	@ResponseBody
	public int chckModify(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im04Service.chckModify(egovMap);
	}
	
	/**
	 * 중간점검결과 수정
	 *
	 */
	@RequestMapping(value = "im/chckRstModify.lims", method = RequestMethod.POST)
	@ResponseBody
	public int chckRstModify(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im04Service.chckRstModify(egovMap);
	}
	
	/**
	 * 중간점검 삭제
	 *
	 */
	@RequestMapping(value = "im/chckDelete.lims", method = RequestMethod.POST)
	@ResponseBody
	public int chckDelete(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im04Service.chckDelete(egovMap);
	}
	
	/**
	 * 중간점검결과 삭제
	 *
	 */
	@RequestMapping(value = "im/chckRstDelete.lims", method = RequestMethod.POST)
	@ResponseBody
	public int chckRstDelete(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im04Service.chckRstDelete(egovMap);
	}
	
	/**
	 * 중간점검 승인요청
	 *
	 */
	@RequestMapping(value = "im/chckApprSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int chckApprSave(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im04Service.chckApprSave(egovMap);
	}
	
	 /**
	 * 중간점검 조회
	 *
	 */
	 @RequestMapping(value = "im/chckSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
     public List<Im01VO> chckSelect(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im04Service.chckSelect(egovMap);
	 }
	 
	 /**
	 * 중간점검 결과 조회
	 *
	 */
	 @RequestMapping(value = "im/chckRstSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
     public List<Im01VO> chckRstSelect(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im04Service.chckRstSelect(egovMap);
	 }
}
