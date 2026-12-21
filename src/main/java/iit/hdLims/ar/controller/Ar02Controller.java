package iit.hdLims.ar.controller;

import iit.hdLims.ar.service.Ar01Service;
import iit.hdLims.ar.service.Ar02Service;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

/**
 * @author Administrator
 * @Discript 실험배정/목록 컨트롤러
 */
@Controller
public class Ar02Controller {

	@Autowired
	private Ar01Service ar01Service;

	@Autowired
	private Ar02Service ar02Service;


	/**
	 * @Method ar0201T
	 * @Date 2016. 5. 4.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 실험배정/목록 탭
	 * @return String
	 */
	@RequestMapping("/ar/ar0201T.lims")
	public String ar0201T(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar0201T";
	}

	/**
	 * @Method ar0201I
	 * @Date 2016. 5. 4.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 실험배정
	 * @return String
	 */
	@RequestMapping("/ar/ar0201I.lims")
	public String ar0201I(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("rsfcSe", "L30002");
		map.put("labDeptCd", session.getLabDeptCd());

		arReqVO = ar01Service.selectArReq(map);
		//로그인한 사용자의 연구소부서
		arReqVO.setRceptDeptCd(session.getLabDeptCd());
		model.addAttribute("arReqVO", arReqVO);
		return "ar/ar0201I";
	}

	/**
	 * @Method ar0201P
	 * @Date 2016. 7. 4.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 의뢰정보
	 * @return String
	 */
	@RequestMapping("/ar/ar0201P.lims")
	public String ar0201P(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("rsfcSe", "L30002");
		map.put("labDeptCd", session.getLabDeptCd());

		arReqVO = ar01Service.selectArReq(map);
		//로그인한 사용자의 연구소부서
		arReqVO.setRceptDeptCd(session.getLabDeptCd());
		model.addAttribute("arReqVO", arReqVO);
		return "ar/pop/ar0201P";
	}



	/**
	 * @Method ar0101M
	 * @Date 2016. 5. 4.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 접수목록
	 * @return String
	 */
	@RequestMapping("/ar/ar0201M.lims")
	public String ar0101M(HttpServletRequest request, Model model, ArReqVO arReqVO) throws Exception {
		return "ar/ar0201M";
	}

	/**
	 * @Method saveReqAssignCheck
	 * 설정완료전에 유효성 체크
	 * @return int
	 */
	@RequestMapping(value="ar02/saveReqAssignCheck.lims", method=RequestMethod.POST)
	@ResponseBody
	public int saveReqAssignCheck(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		return ar02Service.saveReqAssignCheck(arReqVO);
	}

	/**
	 * @Method saveReqAssign
	 * @Date 2016. 5. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 실험배정 저장
	 * 해당 부서의 기술책임자 정보, 특이사항 첨부파일 정보를 저장한다.
	 * 중복된 시험항목이 있을 경우 message를 띄우고 저장하지 않는다.
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar02/saveReqAssign.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO saveReqAssign(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		arReqVO.setChngId(session.getUserId());
		return ar02Service.saveReqAssign(arReqVO);
	}

	/**
	 * @Method rceptCancle
	 * @Date 2016. 5. 9.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 접수취소
	 * @return ArReqVO
	 */
	@RequestMapping(value="ar02/rceptCancle.lims", method=RequestMethod.POST)
	@ResponseBody
	public ArReqVO rceptCancle(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		UserInfoVO session = SessionCheck.getSession(request);
		arReqVO.setReqState("L09011");
		arReqVO.setChngId(session.getUserId());
		return ar02Service.rceptCancle(arReqVO);
	}
}
