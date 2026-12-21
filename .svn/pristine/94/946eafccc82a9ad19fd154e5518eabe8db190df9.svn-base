package iit.hdLims.mg.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.ad.vo.Ad01VO;
import iit.hdLims.mg.service.Mg04Service;
import iit.hdLims.mg.vo.Mg01VO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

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
public class Mg04Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg04Service mg04Service;

	/**
	 * 교육관리 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0401M.lims")
	    public String mg0401() throws Exception {
	    	return "/mg/mg0401M";
	    }

	 /**
	 * 교육 등록
	 *
	 */
	@RequestMapping(value = "mg/edmnSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int edmnSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.edmnSave(egovMap);
	}
	 /**
	 * 교육 수정
	 *
	 */
	@RequestMapping(value = "mg/edmnModify.lims", method = RequestMethod.POST)
	@ResponseBody
	public int edmnModify(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.edmnModify(egovMap);
	}

	 /**
	 * 교육 참여인원 등록
	 *
	 */
	@RequestMapping(value = "mg/edmnUserSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int edmnUserSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.edmnUserSave(egovMap);
	}

	 /**
	 * 승인요청
	 *
	 */
	@RequestMapping(value = "mg/gmEdmnApprSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmEdmnApprSave(HttpServletRequest request, @RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.gmEdmnApprSave(egovMap);
	}

	 /**
	 * 승인요청 상세
	 *
	 */
	@RequestMapping(value = "mg/gmEdmnApprDtlSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmEdmnApprDtlSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.gmEdmnApprDtlSave(egovMap);
	}
	 /**
	 * 결재위치 업데이트
	 *
	 */
	@RequestMapping(value = "mg/gmEdmnApprDtlPosSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmEdmnApprDtlPosSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.gmEdmnApprDtlPosSave(egovMap);
	}

	 /**
	 * 결재ID업데이트
	 *
	 */
	@RequestMapping(value = "mg/gmEdmnApprIdSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmEdmnApprIdSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.gmEdmnApprIdSave(egovMap);
	}

	 /**
	 * 교육목록 조회
	 *
	 */
	 @RequestMapping(value = "mg/gmEdmnSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> gmEdmnSelect(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.gmEdmnSelect(egovMap);
	 }

	 /**
	 * 교육 참여인원 목록 조회
	 *
	 */
	 @RequestMapping(value = "mg/gmEdmnUserSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> gmEdmnUserSelect(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.gmEdmnUserSelect(egovMap);
	 }

	 /**
	 * 결재포지션 조회
	 *
	 */
	 @RequestMapping(value = "mg/posiitonSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> posiitonSelect(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.posiitonSelect(egovMap);
	 }

	 @RequestMapping(value = "mg/posiitonSelectEdu.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> posiitonSelectEdu(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.posiitonSelectEdu(egovMap);
	 }


	 /**
	 * 결재자명 조회
	 *
	 */
	 @RequestMapping("mg/apprNameList.lims")
	 @ResponseBody
	 public List<Mg01VO> apprNameList(HttpServletRequest request, Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.apprNameList(egovMap);
	 }

	 /**
	 * 삭제
	 *
	 */
	 @RequestMapping(value="mg/edmnDel.lims", method=RequestMethod.POST)
	 @ResponseBody
	 public int deleteAdMcrnDiarSDtl(HttpServletRequest request, @RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg04Service.edmnDel(egovMap);
	 }
}
