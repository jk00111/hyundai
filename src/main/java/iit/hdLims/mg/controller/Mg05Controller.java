package iit.hdLims.mg.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.mg.service.Mg05Service;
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
public class Mg05Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Mg05Service mg05Service;

	/**
	 * 교육관리결재 화면
	 *
	 */
	 @RequestMapping(value="mg/mg0501M.lims")
	    public String mg0501() throws Exception {
	    	return "/mg/mg0501M";
	    }
	 /**
	 * 교육목록 조회
	 *
	 */
	 @RequestMapping(value = "mg/gmEdmnSelectAppr.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> gmEdmnSelectAppr(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg05Service.gmEdmnSelectAppr(egovMap);
	 }

	 /**
	 * 교육목록 조회(부재시)
	 *
	 */
	 @RequestMapping(value = "mg/gmEdmnSelectApprOutY.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> gmEdmnSelectApprOutY(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg05Service.gmEdmnSelectApprOutY(egovMap);
	 }

	 /**
	 * 결재정보 조회
	 *
	 */
	 @RequestMapping(value = "mg/apprGmSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public List<Mg01VO> apprGmSelect(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg05Service.apprGmSelect(egovMap);
	 }

	 /**
	 * 결재정보Seq 조회
	 *
	 */
	 @RequestMapping(value = "mg/apprGmSelectSeq.lims")
	 @ResponseBody
	 public Mg01VO apprGmSelectSeq(HttpServletRequest request, Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg05Service.apprGmSelectSeq(egovMap);
	 }

	 /**
	 * 결재마지막차수 조회
	 *
	 */
	 @RequestMapping(value = "mg/selectMaxSeq.lims")
	 @ResponseBody
	 public Mg01VO selectMaxSeq(HttpServletRequest request, Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg05Service.selectMaxSeq(egovMap);
	 }

	 /**
	 * 부재여부 조회
	 *
	 */
	 @RequestMapping(value = "mg/userOutYnSelect.lims", method = RequestMethod.POST)
	 @ResponseBody
	 public Mg01VO userOutYnSelect(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {

		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg05Service.userOutYnSelect(egovMap);
	 }

	 /**
	 * 승인
	 *
	 */
	@RequestMapping(value = "mg/gmEdmnApprUpdate.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmEdmnApprUpdate(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg05Service.gmEdmnApprUpdate(egovMap);
	}

	 /**
	 * 승인(대리자)
	 *
	 */
	@RequestMapping(value = "mg/gmEdmnApprUpdateOutY.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmEdmnApprUpdateOutY(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg05Service.gmEdmnApprUpdateOutY(egovMap);
	}

	 /**
	 * 반려
	 *
	 */
	@RequestMapping(value = "mg/gmEdmnApprBack2.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmEdmnApprBack2(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg05Service.gmEdmnApprBack2(egovMap);
	}
	 /**
	 * 반려(1차결재자)
	 *
	 */
	@RequestMapping(value = "mg/gmEdmnApprBack.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmEdmnApprBack(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg05Service.gmEdmnApprBack(egovMap);
	}

	 /**
	 * 승인 마지막완결 업데이트
	 *
	 */
	@RequestMapping(value = "mg/gmEdmnApprCplUpdate.lims", method = RequestMethod.POST)
	@ResponseBody
	public int gmEdmnApprCplUpdate(HttpServletRequest request,@RequestBody Mg01VO mg01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(mg01VO);
		return mg05Service.gmEdmnApprCplUpdate(egovMap);
	}
}
