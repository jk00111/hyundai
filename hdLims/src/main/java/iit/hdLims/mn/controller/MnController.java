package iit.hdLims.mn.controller;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.mn.service.MnService;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@Controller
public class MnController {

	@Autowired
	private MnService mnService;

	/**
	 * @Method main
	 * @Date 2016. 6. 20
	 * @EditHistory
	 *
	 * @Discript
	 * 메인 화면 전환
	 * @return String
	 */
	@RequestMapping("/main.lims")
	public String main(HttpServletRequest request, HttpServletResponse response, Model model, UserInfoVO vo) {

		String url = request.getRequestURL().toString();

		if(url.startsWith("https://") && (url.indexOf("localhost") < 0)){
			url = url.replaceAll("https://", "http://");
			url = url.replaceAll(":443", "");
			try {
				response.sendRedirect(url);
			} catch (IOException e) {
				e.getStackTrace();
			}
		}

		try {
			UserInfoVO userInfoVO = SessionCheck.getSession(request);
			EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
			map.put("sessionId", userInfoVO.getUserId());
			map.put("sessionNm", userInfoVO.getUserNm());
			vo.setDeptCd(userInfoVO.getDeptCd());
			vo.setUserId(userInfoVO.getUserId());
			vo.setUserNm(userInfoVO.getUserNm());

			EgovMap countMap = mnService.getMainCounts(map);

			model.addAttribute("userVO", userInfoVO);
			model.addAttribute("countMap", countMap);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "mn/mainFrame";
	}

	/**
	 * @Method selectAllMenuList
	 * @Date 2016. 6. 20
	 * @EditHistory
	 *
	 * @Discript
	 * 메뉴 조회
	 * @return List<Map<String,Object>>
	 */
	@RequestMapping("/selectAllMenuList.lims")
	@ResponseBody
	public List<Map<String, Object>> selectAllMenuList(HttpServletRequest request, Model model) throws Exception {

		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		EgovMap egovMap = CommonUtil.voToEgovMap(userInfoVO);
		List<Map<String, Object>> list = mnService.selectAllMenuList(egovMap);
		list = CommonUtil.convertorTreeMap(list, " ", "menuCd", "upperMenuCd", "menuNm", "dispOrder");
		return list;
	}

	/**
	 * @Method updateSubst
	 * @Date 2016. 6. 20.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 대리자 수정
	 * @return UserInfoVO
	 */
    @RequestMapping(value = "mn/updateSubst.lims", method = RequestMethod.POST)
    @ResponseBody
    public ResponseEntity<UserInfoVO> updateSubst(HttpServletRequest request, @RequestBody UserInfoVO vo) throws Exception {
        UserInfoVO userVo = SessionCheck.getSession(request);
        userVo.setSubstId(vo.getSubstId());
        userVo.setSubstNm(vo.getSubstNm());
        userVo.setOutYn(vo.getOutYn());
        userVo.setSubstEndDt(vo.getSubstEndDt());
        return new ResponseEntity<>(mnService.updateSubst(userVo), HttpStatus.OK);
    }

	//분석결재완료 리스트 개수 조회 220419
	@RequestMapping(value="mn/selectPopList.lims")
	@ResponseBody
	public int selectPopList(HttpServletRequest request, Model model) throws Exception {
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
		map.put("sessionId", userInfoVO.getUserId());
		return mnService.selectPopList(map);
	}

	//분석결재 최종완료시 결과입력자에게 팝업 띄우기 220419
	@RequestMapping(value="mn/limsPop.lims")
    public String limsPop(HttpServletRequest request, Model model) throws Exception {
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		model.addAttribute("userVO", userInfoVO);
		return "mn/pop/limsPop";
    }

	//분석결재 최종완료 목록
	@RequestMapping(value="/selectPopListDtl.lims")
	@ResponseBody
    public List<ArReqVO> selectPopListDtl(HttpServletRequest request, Model model) throws Exception {
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
		map.put("rstId", userInfoVO.getUserId());
		return mnService.selectPopListDtl(map);
    }

	//분석결재완료 팝업 다시보지않기 220525
	@RequestMapping(value="/donePopHidingTodayInArReq.lims")
	@ResponseBody
	public int donePopHidingTodayInArReq(HttpServletRequest request, Model model) throws Exception {
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
		map.put("rstId", userInfoVO.getUserId());
		return mnService.donePopHidingTodayInArReq(map);
	}

	//분석결재완료 팝업 다시보지않기 220525
	@RequestMapping(value="/donePopHidingTodayInArItm.lims")
	@ResponseBody
	public int donePopHidingTodayInArItm(HttpServletRequest request, Model model) throws Exception {
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
		map.put("rstId", userInfoVO.getUserId());
		return mnService.donePopHidingTodayInArItm(map);
	}

	// 기안일자 3일 지난 목록 가져오기 = size 1 이상일때 팝업 띄움 230804
	@RequestMapping(value="mn/selectMainPopBecauseThreedaysPastDueDate.lims")
	@ResponseBody
	public List<ArReqVO> selectMainPopBecauseThreedaysPastDueDate(HttpServletRequest request, Model model) throws Exception {
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
		map.put("rstId", userInfoVO.getUserId());
		return mnService.selectMainPopBecauseThreedaysPastDueDate(map);
	}

	//기안일자 3일 지난 목록 보여주는 팝업 - 230804
	@RequestMapping(value="mn/limsPopThreeDaysPast.lims")
    public String limsPopThreeDaysPast(HttpServletRequest request, Model model) throws Exception {
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		model.addAttribute("userVO", userInfoVO);
		return "mn/pop/limsPopThreeDaysPast";
    }


    @RequestMapping(value = "mn/endSubst.lims", method = RequestMethod.POST)
    @ResponseBody
    public ResponseEntity<UserInfoVO> endSubst(HttpServletRequest request, @RequestBody UserInfoVO vo) throws Exception {
        UserInfoVO userVo = SessionCheck.getSession(request);
        userVo.setOutYn(vo.getOutYn());
        return new ResponseEntity<>(mnService.endSubst(userVo), HttpStatus.OK);
    }
}
