package iit.hdLims.sm.controller;

import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.sm.service.Sm13Service;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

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
public class Sm13Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Sm13Service sm13Service;



   /**
	 * @Method 의뢰/목록 페이지 전환
	 * @Date 2016. 4. 29.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰/목록 화면
	 * @return String
	 */
	@RequestMapping("/sm/sm1301T.lims")
	public String ar0101T(HttpServletRequest request, Model model, ArReqVO arReqVO, String srcType) throws Exception {
		model.addAttribute("srcType", srcType);
		return "sm/sm1301T";
	}

	/**
	 * @Method 의뢰 목록 페이지 전환
	 * @Date 2016. 4. 25.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 목록화면
	 * @return String
	 */
	@RequestMapping("/sm/sm1301M.lims")
	public String ar0101M(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "sm/sm1301M";
	}


	/**
	 * @Method 의뢰 등록 페이지 전환
	 * @Date 2016. 4. 25.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 등록화면
	 * @return String
	 */
	@RequestMapping("/sm/sm1301I.lims")
	public String ar0101I(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(arReqVO);
		map.put("rsfcSe", "L30003");
		arReqVO = sm13Service.selectArReq(map);
		//arReqVO = ar09Service.selectListInputReq(map);
		model.addAttribute("arReqVO", arReqVO);
		return "sm/sm1301I";
	}


	/**
	 * @Method selectListReq
	 * @Date 2016. 4. 29.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 목록 조회
	 * @return List<ArReqVO>
	 */
	@RequestMapping(value="sm13/selectListReq.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArReqVO> selectListReq(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("labDeptCd", session.getLabDeptCd());
		return sm13Service.selectListReq(egovMap);
	}

	/**
	 * @Method saveArReq
	 * @Date 2016. 4. 29.
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰 저장
	 * @return ArReqVO
	 */
	@RequestMapping(value="sm13/saveArReq.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO saveArReq(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("userIp", session.getUserIp());
		return sm13Service.saveArReq(egovMap);
	}

}

