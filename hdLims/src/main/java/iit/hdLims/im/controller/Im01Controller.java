package iit.hdLims.im.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.im.service.Im01Service;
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
public class Im01Controller {
	@Autowired
	private Im01Service im01Service;
	
	/**
	 * 장비관리 화면 이동
	 *
	 */
	 @RequestMapping(value="im/im0101M.lims")
	    public String im0101() throws Exception {
	    	return "/im/im0101M";
	    }
	 /**
	 * 장비 저장
	 *
	 */
	 @RequestMapping(value = "im/intmSave.lims", method = RequestMethod.POST)
		@ResponseBody
		public int intmSave(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
			return im01Service.intmSave(egovMap);
		}
	 /**
	 * 장비목록 조회
	 *
	 */
	 @RequestMapping("im/intmSelect.lims")
	 @ResponseBody
     public List<Im01VO> intmSelect(HttpServletRequest request, Im01VO im01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im01Service.intmSelect(egovMap);
	 }
	 
	/**
	 * 이미지fileSeq조회
	 *
	 */
	 @RequestMapping(value = "im/fileSeqSelect.lims")
	 @ResponseBody
     public Im01VO fileSeqSelect(HttpServletRequest request, Im01VO im01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im01Service.fileSeqSelect(egovMap);
	 }
}
