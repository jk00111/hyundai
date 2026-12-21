package iit.hdLims.ad.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.ad.service.Ad01Service;
import iit.hdLims.ad.vo.Ad01Sub02VO;
import iit.hdLims.ad.vo.Ad01VO;
import iit.hdLims.ar.vo.ArItmVO;
import iit.hdLims.ar.vo.ArReqVO;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;
import iit.hdLims.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ad01Controller {

	@Autowired
	private Ad01Service ad01Service;

	/**
	 * 분석일지 결재 화면 이동
	 * @return "/ad/ad0101M"
	 * @exception Exception
	 */
    @RequestMapping("ad/ad0101M.lims")
    public String ad0101M(Model model, Ad01VO ad01VO) throws Exception {
    	model.addAttribute("ad01VO", ad01VO);
        return "/ad/ad0101M";
    }
    /**
	 * @Method selectListReq
	 * @Date 2016. 5. 10.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석 의뢰목록 조회
	 * @return List<ArReqVO>
     * @throws Exception
	 */
	@RequestMapping(value="ad/selectListInputReq.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArReqVO> selectListInputReq(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
		return ad01Service.selectListInputReq(map);
	}
	/**
	 * @Method selectListReq
	 * @Date 2016. 5. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석 항목 목록(항목 그룹)
	 * @return List<ArReqVO>
	 */
	@RequestMapping(value="ad/selectListInputItmGrp.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArItmVO> selectListInputItmGrp(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("labDeptCd", session.getLabDeptCd());
		return ad01Service.selectListInputItmGrp(egovMap);
	}
	/**
	 * @Method selectListInputItmGrpAd
	 * @Date 2016. 5. 16.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석 항목 목록(항목 그룹)
	 * @return List<ArReqVO>
	 */
	@RequestMapping(value="ad/selectListInputItmGrpAd.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<ArItmVO> selectListInputItmGrpAd(HttpServletRequest request, @RequestBody ArReqVO arReqVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(arReqVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		egovMap.put("labDeptCd", session.getLabDeptCd());
		return ad01Service.selectListInputItmGrpAd(egovMap);
	}
	/**
	 * @Method selectListSmp
	 * @Date 2016. 5. 23.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 미생물 시료 목록
	 * @return List<Ad01VO>
	 */
	@RequestMapping(value="ad/selectListInputSmp.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<Ad01VO> selectListInputSmp(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {

		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
		return ad01Service.selectListInputSmp(map);
	}
	/**
	 * @Method selectMcrnDiarDtlLst
	 * @Date 2016. 5. 23.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 미생물 분석일지 상세 리스트 가져오기
	 * @return List<Ad01VO>
	 */
	@RequestMapping(value="ad/selectMcrnDiarDtlLst.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<Ad01VO> selectMcrnDiarDtlLst(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
		return ad01Service.selectMcrnDiarDtlLst(map);
	}
	/**
	 * @Method adMcrnDiarSave
	 * @Date 2016. 5. 24.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 미생물 분석일지 저장
	 * @return int
	 */
	@RequestMapping(value="ad/adMcrnDiarSave.lims", method=RequestMethod.POST)
	@ResponseBody
	public int adMcrnDiarSave(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
		return ad01Service.adMcrnDiarSave(map);
	}
	/**
	 * 분석일지 일괄보기 화면 이동
	 * @return "/ad/pop/ad0101P"
	 * @exception Exception
	 */
    @RequestMapping("ad/ad0101P.lims")
    public String ad0101P(Model model, Ad01VO ad01VO) throws Exception {
    	model.addAttribute("searchType", ad01VO.getSearchType());
        return "/ad/pop/ad0101P";
    }
    /**
	 * 분석일지 일괄보기 default 조회
	 * @return "/ad/pop/ad0101P"
	 * @exception Exception
	 */
    @RequestMapping("ad/selectAd0101Pdefault.lims")
    public EgovMap selectAd0101Pdefault(HttpServletRequest request, Model model, Ad01VO ad01VO) throws Exception {
    	//기본조회
    	EgovMap map = CommonUtil.voToEgovMap(ad01VO);
    	UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
    	EgovMap vo = ad01Service.selectAd0101Pdefault(map);
    	return vo;
    }
    /**
	 * @Method selectAd0101PLst
	 * @Date 2016. 5. 23.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 미생물 분석일지 일괄보기
	 * @return List<Ad01Sub02VO>
	 */
	@RequestMapping(value="ad/selectAd0101PLst.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<Ad01Sub02VO> selectAd0101PLst(HttpServletRequest request, @RequestBody Ad01Sub02VO ad01Sub02VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01Sub02VO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
		return ad01Service.selectAd0101PLst(map);
	}
	/**
	 * @Method selectAd0101PLst2
	 * @Date 2016. 5. 23.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 미생물 분석일지 일괄보기
	 * @return List<Ad01Sub02VO>
	 */
	@RequestMapping(value="ad/selectAd0101PLst2.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<Ad01Sub02VO> selectAd0101PLst2(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		return ad01Service.selectAd0101PLst2(map);
	}
	/**
	 * @Method deleteAdMcrnDiarSDtl
	 * @Date 2016. 6. 27.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 미생물 분석일지 샘플링 일자 변경 분석일지 상세 일괄 삭제 및 샘플링 일자 UPDATE
	 * @return int
	 */
	@RequestMapping(value="ad/deleteAdMcrnDiarSDtl.lims", method=RequestMethod.POST)
	@ResponseBody
	public int deleteAdMcrnDiarSDtl(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
		return ad01Service.deleteAdMcrnDiarSDtl(map);
	}
	/**
	 * @Method checkArReqState
	 * @Date 2016. 7. 5.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 미생물 분석일지 저장시 의뢰 진행상태 확인
	 * @return int
	 */
	@RequestMapping(value="ad/checkArReqState.lims", method=RequestMethod.POST)
	@ResponseBody
	public String checkArReqState(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		return ad01Service.checkArReqState(map);
	}
	/**
	 * @Method selectAd0101PEtc
	 * @Date 2017. 5. 31.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 미생물 분석일지 성상출력(ETC)
	 * @return int
	 */
	@RequestMapping(value="ad/selectAd0101PEtc.lims", method=RequestMethod.POST)
	@ResponseBody
	public String selectAd0101PEtc(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		return ad01Service.selectAd0101PEtc(map);
	}
}
