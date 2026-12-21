package iit.hdLims.ad.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.ad.service.Ad02Service;
import iit.hdLims.ad.vo.Ad01VO;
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
public class Ad02Controller {

	@Autowired
	private Ad02Service ad02Service;

	/**
	 * 유해물질 결재 화면 이동
	 * @return "/ad/ad0201M"
	 * @exception Exception
	 */
    @RequestMapping("ad/ad0201M.lims")
    public String ad0201M(Model model, Ad01VO ad01VO) throws Exception {
    	model.addAttribute("ad01VO", ad01VO);
        return "/ad/ad0201M";
    }
    /**
	 * @Method selectItmSmpLst
	 * @Date 2016. 5. 26.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석 시료목록 조회
	 * @return List<Ad01VO>
     * @throws Exception
	 */
	@RequestMapping(value="ad/selectItmSmpLst.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<Ad01VO> selectItmSmpLst(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
		return ad02Service.selectItmSmpLst(map);
	}
	/**
	 * 유해물질 첨부파일 화면 이동
	 * @return "/ad/pop/ad0201P"
	 * @exception Exception
	 */
    @RequestMapping("ad/ad0201P")
    public String ad0201P(Model model, Ad01VO ad01VO) throws Exception {
    	model.addAttribute("ad01VO", ad01VO);
        return "/ad/pop/ad0201P";
    }
    /**
	 * @Method selectPopSmpList
	 * @Date 2016. 5. 26.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석 시료목록 조회
	 * @return List<Ad01VO>
     * @throws Exception
	 */
	@RequestMapping(value="ad/selectPopSmpList.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<Ad01VO> selectPopSmpList(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
		return ad02Service.selectPopSmpList(map);
	}
	/**
	 * @Method updateAdItmDiarFileIdLst
	 * @Date 2016. 5. 26.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석 일지 첨부파일 저장
	 * @return int
     * @throws Exception
	 */
	@RequestMapping(value="ad/updateAdItmDiarFileIdLst.lims", method=RequestMethod.POST)
	@ResponseBody
	public int updateAdItmDiarFileIdLst(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
		return ad02Service.updateAdItmDiarFileIdLst(map);
	}
	/**
	 * @Method deleteAdItmDiarFileId
	 * @Date 2016. 5. 26.
	 * @Writter Administrator
	 * @EditHistory
	 *
	 * @Discript
	 * 분석 일지 첨부파일 삭제
	 * @return int
     * @throws Exception
	 */
	@RequestMapping(value="ad/deleteAdItmDiarFileId.lims", method=RequestMethod.POST)
	@ResponseBody
	public int deleteAdItmDiarFileId(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
		return ad02Service.deleteAdItmDiarFileId(map);
	}
	/**
	 * 이화학분석일지 일괄보기 화면 이동
	 * @return "/ad/pop/ad0202P"
	 * @exception Exception
	 */
    @RequestMapping("ad/ad0202P.lims")
    public String ad0202P(Model model, Ad01VO ad01VO) throws Exception {
    	model.addAttribute("ad01VO", ad01VO);
    	model.addAttribute("searchType", ad01VO.getSearchType());
        return "/ad/pop/ad0202P";
    }


	/**
	 * 분석일지 추가 정보 목록 조회
	 * @Date 2023.05.25
	 * @return "/ad/ad0201M"
	 * @exception Exception
	 */
	@RequestMapping(value="ad/selectAddInfoList.lims", method=RequestMethod.POST)
	@ResponseBody
	public List<Ad01VO> selectAddInfoList(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		UserInfoVO session = SessionCheck.getSession(request);
		map.put("userId", session.getUserId());
		map.put("labDeptCd", session.getLabDeptCd());
		return ad02Service.selectAddInfoList(map);
	}

	/**
	 * 분석일지 추가 정보 목록 저장
	 * @Date 2023.05.25
	 * @return "/ad/ad0201M"
	 * @exception Exception
	 */
	@RequestMapping(value="ad/saveAddInfoList.lims", method=RequestMethod.POST)
	@ResponseBody
	public int saveAddInfoList(HttpServletRequest request, @RequestBody Ad01VO ad01VO) throws Exception {
		EgovMap map = CommonUtil.voToEgovMap(ad01VO);
		int value = 0;
		if(ad01VO.getInsAddInfoList().size() > 0){
			value += ad02Service.insertAddInfoList(map);
		}
		if(ad01VO.getUpdAddInfoList().size() > 0){
			value += ad02Service.updateAddInfoList(map);
		}
		if(ad01VO.getDelAddInfoList().size() > 0){
			value +=  ad02Service.deleteAddInfoList(map);
		}
		return value;
	}
}
