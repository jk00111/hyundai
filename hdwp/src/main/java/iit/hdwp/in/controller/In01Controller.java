package iit.hdwp.in.controller;

import java.util.List;

import iit.hdwp.cm.service.Cm07Service;
import iit.hdwp.in.service.In01Service;
import iit.hdwp.in.vo.In01VO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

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
public class In01Controller {

	@Autowired
	private In01Service in01Service;

	@Autowired
	private Cm07Service cm07Service;

	/**
	 * 위생이슈 조회 화면
	 *
	 * @return "/in/in0101m"
	 * @exception Exception
	 */
	@RequestMapping(value = "in/in0101m.hdwp")
	public String selectIssueList(Model model, In01VO in01VO) throws Exception {
		//목록으로 돌아갈때 날짜 조회조건 유지되도록 수정 220419
		if(in01VO.getDatepicker1() != null){
			model.addAttribute("datepicker1", in01VO.getDatepicker1());
		}
		if(in01VO.getDatepicker2() != null){
			model.addAttribute("datepicker2", in01VO.getDatepicker2());
		}
		return "/in/in0101m";

	}

	/**
	 * 위생이슈 등록 화면
	 *
	 * @return "/in/in0101i"
	 * @exception Exception
	 */
	@RequestMapping(value = "in/in0101i.hdwp")
	public String IssueSave(HttpServletRequest request, Model model, In01VO in01VO) throws Exception {
		boolean auth = false;
		String sityIssueIdx = null;
		if (in01VO.getSityIssueIdx() == null) {
			auth = true;
		} else {
			UserInfoVO UserInfoVO = SessionCheck.getSession(request);
			if (in01VO.getCreateId().equals(UserInfoVO.getUserId()) || "Y".equals(UserInfoVO.getLabSeYn())) {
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
		//목록으로 돌아갈때 날짜 조회조건 유지되도록 수정 220419
		model.addAttribute("datepicker1", in01VO.getDatepicker1());
		model.addAttribute("datepicker2", in01VO.getDatepicker2());
		model.addAttribute("viewMode", in01VO.getViewMode());
		return "/in/in0101i";

	}

	/**
	 * 위생이슈 조회
	 *
	 * @param In01VO
	 * @return List<In01VO>
	 * @throws Exception
	 * @retrun List<In01VO>
	 */
	@RequestMapping("in/selectIssueList.hdwp")
	@ResponseBody
	public List<In01VO> selectIssueList(HttpServletRequest request, In01VO In01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In01VO);
		System.out.println(egovMap);
		return in01Service.selectIssueList(egovMap);
	}

	/**
	 * 위생이슈 저장
	 *
	 * @param In01VO
	 * @return List<In01VO>
	 * @throws Exception
	 * @retrun List<In01VO>
	 */
	@RequestMapping(value = "in/issueSave.hdwp", method = RequestMethod.POST)
	@ResponseBody
	public int issueSave(HttpServletRequest request, @RequestBody In01VO In01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In01VO);
		return in01Service.issueSave(egovMap);
	}

	/**
	 * 위생이슈 상세보기
	 *
	 * @param In01VO
	 * @return In01VO
	 * @exception Exception
	 */
	@RequestMapping(value = "in/selectIssue.hdwp")
	@ResponseBody
	public In01VO selectIssue(HttpServletRequest request, In01VO in01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(in01VO);
		return in01Service.selectIssue(egovMap);
	}

	/**
	 * 위생이슈 삭제
	 *
	 * @param In01VO
	 * @return List<In01VO>
	 * @throws Exception
	 * @retrun List<In01VO>
	 */
	@RequestMapping("in/issueDelete.hdwp")
	@ResponseBody
	public int issueDelete(HttpServletRequest request, In01VO In01VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(In01VO);
		return in01Service.issueDelete(egovMap);
	}

	@RequestMapping(value="in/pop/in0101p.hdwp")
    public String popPrint(HttpServletRequest request, Model model ,In01VO in01VO) throws Exception {
		model.addAttribute("in01VO", in01VO);
		return "in/pop/in0101p";
    }

}
