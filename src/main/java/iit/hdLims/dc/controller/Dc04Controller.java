package iit.hdLims.dc.controller;

import iit.hdLims.dc.service.Dc04Service;
import iit.hdLims.dc.vo.Dc01VO;
import iit.hdLims.util.CommonUtil;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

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
public class Dc04Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Dc04Service dc04Service;

	/**
	 * 문서관리결재 화면
	 *
	 */
	 @RequestMapping(value="dc/dc0401M.lims")
	    public String mg0501() throws Exception {
	    	return "/dc/dc0401M";
	    }


	 /**
	 * 문서목록 조회
	 *
	 */
	 @RequestMapping(value = "dc/dcSelectAppr.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Dc01VO> gmCmskSelectAppr(HttpServletRequest request,@RequestBody Dc01VO dc01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc04Service.dcSelectAppr(egovMap);
	 }

	 /**
	 * 승인
	 *
	 */
	@RequestMapping(value = "dc/dcApprUpdate.lims", method = RequestMethod.POST)
	@ResponseBody
	public int dcApprUpdate(HttpServletRequest request,@RequestBody Dc01VO dc01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc04Service.dcApprUpdate(egovMap);
	}

	/**
	 * 승인(대리자)
	 *
	 */
	@RequestMapping(value = "dc/dcApprUpdateOutY.lims", method = RequestMethod.POST)
	@ResponseBody
	public int dcApprUpdateOutY(HttpServletRequest request,@RequestBody Dc01VO dc01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc04Service.dcApprUpdateOutY(egovMap);
	}

	 /**
	 * 부재여부 조회
	 *
	 */
	 @RequestMapping(value = "dc/userOutYnSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public Dc01VO userOutYnSelect(HttpServletRequest request,@RequestBody Dc01VO dc01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc04Service.userOutYnSelect(egovMap);
	 }

	 /**
	 * 결재정보 조회
	 *
	 */
	 @RequestMapping(value = "dc/apprDcSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Dc01VO> apprDcSelect(HttpServletRequest request,@RequestBody Dc01VO dc01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc04Service.apprDcSelect(egovMap);
	 }

	 /**
	 * 결재정보Seq 조회
	 *
	 */
	 @RequestMapping(value = "dc/apprDcSelectSeq.lims")
	 @ResponseBody
	 public Dc01VO apprDcSelectSeq(HttpServletRequest request, Dc01VO dc01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc04Service.apprDcSelectSeq(egovMap);
	 }

	 /**
	 * 결재마지막차수 조회
	 *
	 */
	 @RequestMapping(value = "dc/selectMaxSeq.lims")
	 @ResponseBody
	 public Dc01VO selectMaxSeq(HttpServletRequest request, Dc01VO dc01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc04Service.selectMaxSeq(egovMap);
	 }

	 /**
	 * 승인 마지막완결 업데이트
	 *
	 */
	@RequestMapping(value = "dc/dcApprCplUpdate.lims", method = RequestMethod.POST)
	@ResponseBody
	public int dcApprCplUpdate(HttpServletRequest request,@RequestBody Dc01VO dc01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc04Service.dcApprCplUpdate(egovMap);
	}

	 /**
	 * 반려
	 *
	 */
	@RequestMapping(value = "dc/dcApprBack2.lims", method = RequestMethod.POST)
	@ResponseBody
	public int dcApprBack2(HttpServletRequest request,@RequestBody Dc01VO dc01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc04Service.dcApprBack2(egovMap);
	}
	 /**
	 * 반려(1차결재자)
	 *
	 */
	@RequestMapping(value = "dc/dcApprBack.lims", method = RequestMethod.POST)
	@ResponseBody
	public int dcApprBack(HttpServletRequest request,@RequestBody Dc01VO dc01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc04Service.dcApprBack(egovMap);
	}
	/**
	 * 대결자 여부 조회
	 *
	 */
	 @RequestMapping(value = "dc/apprUserSelect.lims")
	 @ResponseBody
	 public Dc01VO apprUserSelect(HttpServletRequest request, Dc01VO dc01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(dc01VO);
		return dc04Service.apprUserSelect(egovMap);
	 }
}
