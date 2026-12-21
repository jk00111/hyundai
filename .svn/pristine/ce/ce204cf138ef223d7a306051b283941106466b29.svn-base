package iit.hdLims.im.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.im.service.Im02Service;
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
public class Im02Controller {
	@Autowired
	private Im02Service im02Service;
	
	/**
	 * 장비 수선 화면 이동
	 *
	 */
	 @RequestMapping(value="im/im0201M.lims")
	    public String im0201() throws Exception {
	    	return "/im/im0201M";
	    }
	 /**
	 * 장비수선 저장
	 *
	 */
	 @RequestMapping("im/repaSave.lims")
		@ResponseBody
		public int repaSave(HttpServletRequest request, Im01VO im01VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
			return im02Service.repaSave(egovMap);
		}
	 /**
	 * 장비수선목록 삭제
	 *
	 */
	 @RequestMapping("im/repaDelete.lims")
		@ResponseBody
		public int repaDelete(HttpServletRequest request, Im01VO im01VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
			return im02Service.repaDelete(egovMap);
		}
	 /**
	 * 장비수선목록 조회
	 *
	 */
	 @RequestMapping(value = "im/repaSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
     public List<Im01VO> repaSelect(HttpServletRequest request,@RequestBody Im01VO im01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(im01VO);
		return im02Service.repaSelect(egovMap);
	 }
}
