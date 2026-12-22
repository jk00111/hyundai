package iit.hdwp.sc.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.sc.service.Sc02Service;
import iit.hdwp.sc.vo.Sc02VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Sc02Controller {
	@Autowired
	private Sc02Service sc02Service;

	/**
	 * 일일점검 조회 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc0201M.hdwp")
    public String sc0201M(Model model, Sc02VO sc02VO) throws Exception {
    	model.addAttribute("sc02VO", sc02VO);
        return "/sc/sc0201M";
    }
    /**
	 * 일일점검 목록 조회
	 *
	 * @param Sc02VO
	 * @return List<Sc02VO>
	 * @throws Exception
	 * @retrun List<Sc02VO>
	 */
	@RequestMapping("sc/selectScDiatyChckList.hdwp")
	@ResponseBody
	public List<Sc02VO> selectScDiatyChckList(HttpServletRequest request, Sc02VO sc02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc02VO);
		UserInfoVO userInfoVO = SessionCheck.getSession(request);
		egovMap.put("userId", userInfoVO.getUserId());
		egovMap.put("labSeYn", userInfoVO.getLabSeYn());;
		egovMap.put("roleNo", userInfoVO.getRoleNo());
		return sc02Service.selectScDiatyChckList(egovMap);
	}
	/**
	 * 일일점검 등록 화면 이동
	 * @return "/common/NoticeDetail"
	 * @exception Exception
	 */
    @RequestMapping("sc/sc0201I.hdwp")
    public String sc0201I(Model model, Sc02VO sc02VO) throws Exception {
    	model.addAttribute("sc02VO", sc02VO);
        return "/sc/sc0201I";
    }
    /**
	 * 일일점검 점검항목 목록 조회
	 *
	 * @param Sc02VO
	 * @return List<Sc02VO>
	 * @throws Exception
	 * @retrun List<Sc02VO>
	 */
	@RequestMapping("sc/selectSc0201IDiaryChckIemList.hdwp")
	@ResponseBody
	public List<Sc02VO> selectSc0201IDiaryChckIemList(HttpServletRequest request, Sc02VO sc02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc02VO);
		return sc02Service.selectSc0201IDiaryChckIemList(egovMap);
	}
	/**
	 * 일일점검 점검항목 등록
	 *
	 * @param Sc02VO
	 * @return List<Sc02VO>
	 * @throws Exception
	 * @retrun List<Sc02VO>
	*/
	@RequestMapping(value="sc/sc0201Isave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public EgovMap sc0201Isave(HttpServletRequest request, @RequestBody Sc02VO sc02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc02VO);
		return sc02Service.sc0201Isave(egovMap);
	}
	/**
	 * 일일점검 점검항목 등록 중복여부
	 *
	 * @param Sc02VO
	 * @return boolean
	 * @throws Exception
	 * @retrun boolean
	*/
	@RequestMapping("sc/sc0201ICheckSave.hdwp")
	@ResponseBody
	public boolean sc0201ICheckSave(HttpServletRequest request, Sc02VO sc02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc02VO);
		return sc02Service.sc0201ICheckSave(egovMap);
	}
	/**
	 * 일일점검 점검항목 삭제
	 *
	 * @param Sc02VO
	 * @return boolean
	 * @throws Exception
	 * @retrun boolean
	*/
	@RequestMapping("sc/scDiaryChckDelete.hdwp")
	@ResponseBody
	public int scDiaryChckDelete(HttpServletRequest request, Sc02VO sc02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc02VO);
		return sc02Service.scDiaryChckDelete(egovMap);
	}
	/**
	 * 일일점검 조치사항, 결재 등록
	 *
	 * @param Sc02VO
	 * @return int
	 * @throws Exception
	 * @retrun int
	*/
	@RequestMapping(value="sc/sc0201MSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int sc0201MSave(HttpServletRequest request, @RequestBody Sc02VO sc02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc02VO);

		System.err.println("con...alertId:::::" + egovMap.get("alertId"));

		return sc02Service.sc0201MSave(egovMap);
	}
	/**
	 * 일일점검 임시저장
	 *
	 * @param Sc02VO
	 * @return int
	 * @throws Exception
	 * @retrun int
	*/
	@RequestMapping(value="sc/sc0201MTempSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int sc0201MTempSave(HttpServletRequest request, @RequestBody Sc02VO sc02VO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(sc02VO);
		return sc02Service.sc0201MTempSave(egovMap);
	}
	 /**
	 * 일일점검 결재 조회
	 *
	 * @param Sc02VO
	 * @return List<Sc02VO>
	 * @throws Exception
	 * @retrun List<Sc02VO>
	 */
	@RequestMapping(value="sc/selectScDiatyAppr.hdwp")
	@ResponseBody
	public Sc02VO selectScDiatyAppr(HttpServletRequest request,  Sc02VO sc02VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(sc02VO);
		return sc02Service.selectScDiatyAppr(map);
	}
	/**
	 * 일일점검 조치사항저장
	 *
	 * @param Sc02VO
	 * @return int
	 * @throws Exception
	 * @retrun int
	*/
	@RequestMapping(value="sc/updateSc0201Mmanagt.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int updateSc0201Mmanagt(HttpServletRequest request, @RequestBody Sc02VO sc02VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(sc02VO);
		return sc02Service.updateSc0201Mmanagt(map);
	}
	/*첨부파일 저장*/
	@RequestMapping(value="sc/fileSave.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public int fileSave(HttpServletRequest request, @RequestBody Sc02VO sc02VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(sc02VO);
		return sc02Service.fileSave(map);
	}
}
