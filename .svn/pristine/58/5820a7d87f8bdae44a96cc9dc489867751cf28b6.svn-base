package iit.hdLims.im.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.im.service.Im05Service;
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
public class Im05Controller {
	@Autowired
	private Im05Service im05Service;

	/**
	 * 중간점검결재 화면 이동
	 *
	 */
	 @RequestMapping(value="im/im0501M.lims")
	    public String im0501() throws Exception {
	    	return "/im/im0501M";
	    }
	 /**
	 * 중간점검결재 목록 조회
	 *
	 */
	 @RequestMapping(value = "im/chckApprSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
     public List<Im01VO> chckApprSelect(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im05Service.chckApprSelect(egovMap);
	 }
	 
		/**
		 * 중간점검 승인
		 *
		 */
		@RequestMapping(value = "im/skilChckApprSave.lims", method = RequestMethod.POST)
		@ResponseBody
		public int skilChckApprSave(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
			return im05Service.skilChckApprSave(egovMap);
		}
}
