package iit.hdLims.mg.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.mg.service.Mg06Service;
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
public class Mg06Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg06Service mg06Service;

	/**
	 * 직무인증 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0601M.lims")
	    public String mg0601() throws Exception {
	    	return "/mg/mg0601M";
	    }

	 /**
	 * 직무내역 저장
	 *
	 */
	@RequestMapping(value = "mg/rscrRsfcSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int rscrRsfcSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.rscrRsfcSave(egovMap);
	}

	 /**
	 * 직무내역 수정
	 *
	 */
	@RequestMapping(value = "mg/rscrRsfcSaveModify.lims", method = RequestMethod.POST)
	@ResponseBody
	public int rscrRsfcSaveModify(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.rscrRsfcSaveModify(egovMap);
	}

	 /**
	 * 연구원직무상세 저장
	 *
	 */
	@RequestMapping(value = "mg/labUserRsfcDtlSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int labUserRsfcDtlSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.labUserRsfcDtlSave(egovMap);
	}

	 /**
	 * 연구원직무상세 수정
	 *
	 */
	@RequestMapping(value = "mg/labUserRsfcDtlSaveModify.lims", method = RequestMethod.POST)
	@ResponseBody
	public int labUserRsfcDtlSaveModify(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.labUserRsfcDtlSaveModify(egovMap);
	}

	 /**
	 * 직무이력 조회
	 *
	 */
	 @RequestMapping(value = "mg/rscrRsfcSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> rscrRsfcSelect(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.rscrRsfcSelect(egovMap);
	 }

	 /**
	 * 직무이력 삭제
	 *
	 */
	 @RequestMapping(value = "mg/rscrRsfcDelete.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public int rscrRsfcDelete(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		 EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		 return mg06Service.rscrRsfcDelete(egovMap);
	 }


	 /**
	 * 직무내역 조회
	 *
	 */
	 @RequestMapping(value = "mg/userRsfcDtlSelectList.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> userRsfcDtlSelectList(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.userRsfcDtlSelectList(egovMap);
	 }

	 /**
	 * 첨부파일 조회
	 *
	 */
	 @RequestMapping(value = "mg/userFileAddList.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> userFileAddList(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.userFileAddList(egovMap);
	 }

	 /**
	 * 연구원 직책 상세 리스트 조회
	 *
	 */
	 @RequestMapping(value = "mg/mgLabUserRsfcDtlSelect.lims")
	 @ResponseBody
	 public Mg01VO mgLabUserRsfcDtlSelect(HttpServletRequest request, Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.mgLabUserRsfcDtlSelect(egovMap);
	 }

	 /**
	 * 승인요청
	 *
	 */
	@RequestMapping("mg/mgRsfcApprSave.lims")
	@ResponseBody
	public int mgRsfcApprSave(HttpServletRequest request, Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.mgRsfcApprSave(egovMap);
	}

	 /**
	 * 승인요청 상세
	 *
	 */
	@RequestMapping(value = "mg/mgRsfcApprDtlSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int mgRsfcApprDtlSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.mgRsfcApprDtlSave(egovMap);
	}

	 /**
	 * 결재위치 업데이트
	 *
	 */
	@RequestMapping(value = "mg/mgRsfcApprDtlPosSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int mgRsfcApprDtlPosSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.mgRsfcApprDtlPosSave(egovMap);
	}

	 /**
	 * 결재ID업데이트
	 *
	 */
	@RequestMapping(value = "mg/mgRsfcApprIdSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int mgRsfcApprIdSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.mgRsfcApprIdSave(egovMap);
	}

	 /**
	 * 연구원 경력 저장
	 *
	 */
	@RequestMapping(value = "mg/docFileSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int docFileSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg06Service.docFileSave(egovMap);
	}

}
