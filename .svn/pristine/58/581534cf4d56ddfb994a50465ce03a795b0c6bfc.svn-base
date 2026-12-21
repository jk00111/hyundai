package iit.hdLims.mg.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.mg.service.Mg02Service;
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
public class Mg02Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg02Service mg02Service;

	/**
	 * 비교숙련도 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0201M.lims")
	    public String mg0201() throws Exception {
	    	return "/mg/mg0201M";
	    }

	 /**
	 * 비교숙련도 등록
	 *
	 */
	@RequestMapping(value = "mg/cmskSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int cmskSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg02Service.cmskSave(egovMap);
	}

	 /**
	 * 교육 수정
	 *
	 */
	@RequestMapping(value = "mg/cmskModify.lims", method = RequestMethod.POST)
	@ResponseBody
	public int cmskModify(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg02Service.cmskModify(egovMap);
	}

	/**
	 * 교육 수정
	 *
	 */
	@RequestMapping(value = "mg/cmskDel.lims", method = RequestMethod.POST)
	@ResponseBody
	public int cmskDel(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg02Service.cmskDel(egovMap);
	}


	 /**
	 * 비교숙련도 참여인원 등록
	 *
	 */
	@RequestMapping(value = "mg/cmskUserSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int cmskUserSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg02Service.cmskUserSave(egovMap);
	}

	 /**
	 * 비교숙련도 목록 조회
	 *
	 */
	 @RequestMapping(value = "mg/gmCmskSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> gmCmskSelect(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg02Service.gmCmskSelect(egovMap);
	 }

	 /**
	 * 비교숙련도 참여인원 목록 조회
	 *
	 */
	 @RequestMapping(value = "mg/gmCmskUserSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> gmCmskUserSelect(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg02Service.gmCmskUserSelect(egovMap);
	 }

	 /**
	 * 승인요청
	 *
	 */
	@RequestMapping("mg/gmCmskApprSave.lims")
	@ResponseBody
	public int gmCmskApprSave(HttpServletRequest request, Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg02Service.gmCmskApprSave(egovMap);
	}

	 /**
	 * 승인요청 상세
	 *
	 */
	@RequestMapping(value = "mg/gmCmskApprDtlSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmCmskApprDtlSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg02Service.gmCmskApprDtlSave(egovMap);
	}
	 /**
	 * 결재위치 업데이트
	 *
	 */
	@RequestMapping(value = "mg/gmCmskApprDtlPosSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmCmskApprDtlPosSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg02Service.gmCmskApprDtlPosSave(egovMap);
	}

	 /**
	 * 결재ID업데이트
	 *
	 */
	@RequestMapping(value = "mg/gmCmskApprIdSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmCmskApprIdSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg02Service.gmCmskApprIdSave(egovMap);
	}
}
