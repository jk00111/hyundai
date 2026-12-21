package iit.hdLims.im.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.im.service.Im03Service;
import iit.hdLims.im.vo.Im01VO;
import iit.hdLims.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Im03Controller {
	@Autowired
	private Im03Service im03Service;
	
	/**
	 * 장비 교정 화면 이동
	 *
	 */
	 @RequestMapping(value="im/im0301M.lims")
	    public String im0301(HttpServletRequest request, Model model, Im01VO im01VO) throws Exception {
	    	return "/im/im0301M";
	    }
	 /**
	 * 장비교정 저장
	 *
	 */
	 @RequestMapping("im/pofrSave.lims")
		@ResponseBody
		public int pofrSave(HttpServletRequest request, Im01VO im01VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
			return im03Service.pofrSave(egovMap);
		}
	 
	 /**
	 * 장비교정 조회
	 *
	 */
	 @RequestMapping(value = "im/pofrSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
     public List<Im01VO> pofrSelect(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im03Service.pofrSelect(egovMap);
	 }
}
