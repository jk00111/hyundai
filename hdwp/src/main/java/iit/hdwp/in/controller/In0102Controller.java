package iit.hdwp.in.controller;

import iit.hdwp.cm.service.Cm07Service;
import iit.hdwp.in.service.In0102Service;
import iit.hdwp.in.vo.In0102VO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.util.Strings;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class In0102Controller {

	@Autowired
	private In0102Service in01Service;

	@Autowired
	private Cm07Service cm07Service;

	/**
	 * 위생이슈 조회 화면
	 *
	 * @return "/in/in0101m"
	 * @exception Exception
	 */
	@RequestMapping(value = "in/in0102m.hdwp")
	public String selectIssueList() throws Exception {
		return "/in/in010102m";

	}

	/**
	 * 위생이슈 등록 화면
	 *
	 * @return "/in/in0101i"
	 * @exception Exception
	 */
	@RequestMapping(value = "in/in0102i.hdwp")
	public String IssueSave(HttpServletRequest request, Model model, In0102VO in01VO) throws Exception {
		boolean auth = false;
		String sityIssueIdx = null;
		if (in01VO.getSityIssueIdx() == null) {
			auth = true;
		} else {
			UserInfoVO UserInfoVO = SessionCheck.getSession(request);
			if (in01VO.getCreateId().equals(UserInfoVO.getUserId()) || "Y".equals(UserInfoVO.getLabSeYn())|| "QA700105".equals(UserInfoVO.getDeptCd())
					|| "QA700103".equals(UserInfoVO.getDeptCd())) {  //품질보증팀 위생안전팀 추가 20190318.
				auth = true;
			}
			sityIssueIdx = in01VO.getSityIssueIdx();

			//알람해제
			if(Strings.isNotEmpty(in01VO.getAlertId())){
				EgovMap egovMap = CommonUtil.voToEgovMap(in01VO);
				egovMap.put("userId", UserInfoVO.getUserId());
				cm07Service.alertInfoConfmDtUpdate(egovMap);
			}

		}
		model.addAttribute("auth", auth);
		model.addAttribute("sityIssueIdx", sityIssueIdx);
		model.addAttribute("viewMode", in01VO.getViewMode());
		return "/in/in010102i";

	}

	/**
	 * 위생이슈 조회
	 *
	 * @param In0102VO
	 * @return List<In0102VO>
	 * @throws Exception
	 * @retrun List<In0102VO>
	 */
	@RequestMapping("in/selectIssueList2.hdwp")
	@ResponseBody
	public List<In0102VO> selectIssueList(HttpServletRequest request, In0102VO In0102VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In0102VO);
		System.out.println(egovMap);
		return in01Service.selectIssueList(egovMap);
	}

	/**
	 * 위생이슈 저장
	 *
	 * @param In0102VO
	 * @return List<In0102VO>
	 * @throws Exception
	 * @retrun List<In0102VO>
	 */
	@RequestMapping(value = "in/issueSave2.hdwp", method = RequestMethod.POST)
	@ResponseBody
	public int issueSave(HttpServletRequest request, @RequestBody In0102VO In0102VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In0102VO);
		return in01Service.issueSave(egovMap);
	}

	/**
	 * 위생이슈 상세보기
	 *
	 * @param In0102VO
	 * @return In0102VO
	 * @exception Exception
	 */
	@RequestMapping(value = "in/selectIssue2.hdwp")
	@ResponseBody
	public In0102VO selectIssue(HttpServletRequest request, In0102VO in01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(in01VO);
		return in01Service.selectIssue(egovMap);
	}

	/**
	 * 위생이슈 삭제
	 *
	 * @param In0102VO
	 * @return List<In0102VO>
	 * @throws Exception
	 * @retrun List<In0102VO>
	 */
	@RequestMapping("in/issueDelete2.hdwp")
	@ResponseBody
	public int issueDelete(HttpServletRequest request, In0102VO In0102VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In0102VO);
		return in01Service.issueDelete(egovMap);
	}

	@RequestMapping(value="in/pop/in0102p.hdwp")
    public String popPrint(HttpServletRequest request, Model model ,In0102VO in01VO) throws Exception {
		model.addAttribute("in01VO", in01VO);
		return "in/pop/in010102p";
    }

}
