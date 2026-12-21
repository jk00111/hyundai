package iit.hdLims.mg.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.mg.service.Mg01Service;
import iit.hdLims.mg.vo.Mg01VO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Mg01Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg01Service mg01Service;

	/**
	 * 연구원관리 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0101M.lims")
	    public String mg0101M(HttpServletRequest request, Model model, Mg01VO mg01VO) throws Exception {
		 	EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		    String auditYn = mg01Service.getCurrentMenuOfAuditYn(egovMap);
		 	model.addAttribute("auditYn", auditYn);
	    	return "/mg/mg0101M";
	    }

	/**
	 * 연구원관리 탭
	 *
	 */
	 @RequestMapping(value="mg/mg0101T.lims")
	    public String mg0101T(HttpServletRequest request, Model model, Mg01VO mg01VO) throws Exception {
	    	return "/mg/mg0101T";
	    }
	 /**
	 * 직무인증및자격인증 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0102M.lims")
	    public String mg0102M(HttpServletRequest request, Model model, Mg01VO mg01VO) throws Exception {
	    	return "/mg/mg0102M";
	    }
	 /**
	 * 직무기술서 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0103M.lims")
	    public String mg0103M(HttpServletRequest request, Model model, Mg01VO mg01VO) throws Exception {
	    	return "/mg/mg0103M";
	    }
	 /**
	 * 교육이슈 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0104M.lims")
	    public String mg0104M(HttpServletRequest request, Model model, Mg01VO mg01VO) throws Exception {
	    	return "/mg/mg0104M";
	    }
	 /**
	 * 숙련도 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0105M.lims")
	    public String mg0105M(HttpServletRequest request, Model model, Mg01VO mg01VO) throws Exception {
	    	return "/mg/mg0105M";
	    }
	 /**
	 * 연구원목록 조회
	 *
	 */
	 @RequestMapping(value="mg/labUserSelect.lims", method=RequestMethod.POST)
	 @ResponseBody

     public List<Mg01VO> labUserSelect(HttpServletRequest request, @RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg01Service.labUserSelect(egovMap);
	 }
	 /**
	 * 연구원정보 저장
	 *
	 */
	 @RequestMapping("mg/rscrInfoSave.lims")
		@ResponseBody
		public int rscrInfoSave(HttpServletRequest request, Mg01VO mg01VO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
			return mg01Service.rscrInfoSave(egovMap);
		}
	 /**
	 * 연구원 경력 저장
	 *
	 */
	@RequestMapping(value = "mg/crqfSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int crqfSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg01Service.crqfSave(egovMap);
	}
	 /**
	 * 연구원 자격증 저장
	 *
	 */
	@RequestMapping(value = "mg/careSave.lims", method = RequestMethod.POST)
	@ResponseBody
	public int careSave(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg01Service.careSave(egovMap);
	}

	 /**
	 * 경력 목록조회
	 *
	 */
	 @RequestMapping(value = "mg/crqfSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
    public List<Mg01VO> crqfSelect(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg01Service.crqfSelect(egovMap);
	 }

	 /**
	 * 자격증 목록조회
	 *
	 */
	 @RequestMapping(value = "mg/careSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
    public List<Mg01VO> careSelect(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg01Service.careSelect(egovMap);
	 }

	 /**
	 * 숙련도 목록조회
	 *
	 */
	 @RequestMapping(value = "mg/gmCmskSelectMaster.lims", method = RequestMethod.POST)
	 @ResponseBody
    public List<Mg01VO> gmCmskSelectMaster(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg01Service.gmCmskSelectMaster(egovMap);
	 }

	 /**
	 * 교육 목록조회
	 *
	 */
	 @RequestMapping(value = "mg/gmEdmnSelectMaster.lims", method = RequestMethod.POST)
	 @ResponseBody
    public List<Mg01VO> gmEdmnSelectMaster(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg01Service.gmEdmnSelectMaster(egovMap);
	 }

	 /**
	 * 직무기술서 목록조회
	 *
	 */
	 @RequestMapping(value = "mg/rsfcDtlSelectMaster.lims", method = RequestMethod.POST)
	 @ResponseBody
    public List<Mg01VO> rsfcDtlSelectMaster(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg01Service.rsfcDtlSelectMaster(egovMap);
	 }

	 /**
	 * 직무인증및자격인증 목록 조회
	 *
	 */
	 @RequestMapping(value = "mg/mgLabUserRsfcSelectMaster.lims")
	 @ResponseBody
	 public Mg01VO mgLabUserRsfcSelectMaster(HttpServletRequest request, Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg01Service.mgLabUserRsfcSelectMaster(egovMap);
	 }

	 /**
	 * 직무대행자 저장
	 *
	 */
	@RequestMapping(value = "mg/mgLabUserRsfcDtlVrscUpdate.lims", method = RequestMethod.POST)
	@ResponseBody
	public int mgLabUserRsfcDtlVrscUpdate(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg01Service.mgLabUserRsfcDtlVrscUpdate(egovMap);
	}


	@RequestMapping(value = "mg/selectRsfcData.lims", method = RequestMethod.POST)
	@ResponseBody
   public List<Mg01VO> selectRsfcData(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg01Service.selectRsfcData(egovMap);
	 }
}
