package iit.hdwp.ra.controller;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import iit.hdwp.cm.service.Cm02Service;
import iit.hdwp.ra.service.Ra02Service;
import iit.hdwp.ra.vo.Ra02VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.egov.EgovBasicLogger;
import iit.hdwp.util.egov.EgovProperties;
import iit.hdwp.util.egov.EgovResourceCloseHelper;
import iit.hdwp.util.egov.EgovWebUtil;
import iit.hdwp.util.egov.file.EgovFormBasedFileVO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ra02Controller {
	@Autowired
	private Ra02Service ra02Service;

	@Autowired
    private Cm02Service cm02Service;

	/**
	 * 가접수 화면
	 * @return "/ra/ra0201I"
	 * @exception Exception
	 */
    @RequestMapping(value="ra/ra0201I.hdwp")
    public String vrtlReq() throws Exception {
        return "/ra/ra0201I";

    }
    //첨부파일 팝업
    @RequestMapping(value="ra/ra0201P.hdwp")
    public String ra0201P(Model model, Ra02VO ra02VO) throws Exception {
    	model.addAttribute("ra02VO", ra02VO);
        return "/ra/ra0201P";

    }

    /**
   	 * 시료 등록
   	 *
   	 * @param Ra02VO
   	 * @return List<Ra02VO>
   	 * @throws Exception
   	 * @retrun List<Ra02VO>
   	 */
   	@RequestMapping(value="ra/vrtlReqSave.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int vrtlReqSave(HttpServletRequest request, @RequestBody Ra02VO ra02VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(ra02VO);
   		return ra02Service.vrtlReqSave(egovMap);
   	}

   	/**
   	 * 의뢰정보 등록
   	 *
   	 * @param Ra02VO
   	 * @return List<Ra02VO>
   	 * @throws Exception
   	 * @retrun List<Ra02VO>
   	 */
   	@RequestMapping(value="ra/avVrtlReqSave.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int avVrtlReqSave(HttpServletRequest request, @RequestBody Ra02VO ra02VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(ra02VO);
   		return ra02Service.avVrtlReqSave(egovMap);
   	}

   	/**
   	 * 시험의뢰 시료 등록
   	 *
   	 * @param Ra02VO
   	 * @return List<Ra02VO>
   	 * @throws Exception
   	 * @retrun List<Ra02VO>
   	 */
   	@RequestMapping(value="ra/vrtlReqSaveSampleReal.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int vrtlReqSaveSampleReal(HttpServletRequest request, @RequestBody Ra02VO ra02VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(ra02VO);
   		return ra02Service.vrtlReqSaveSampleReal(egovMap);
   	}

   	/**
   	 * 시험의뢰 의뢰정보 등록
   	 *
   	 * @param Ra02VO
   	 * @return List<Ra02VO>
   	 * @throws Exception
   	 * @retrun List<Ra02VO>
   	 */
   	@RequestMapping(value="ra/vrtlReqSaveReal.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int vrtlReqSaveReal(HttpServletRequest request, @RequestBody Ra02VO ra02VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(ra02VO);
   		return ra02Service.vrtlReqSaveReal(egovMap);
   	}
   	/**
   	 * 의뢰정보 수정
   	 *
   	 * @param Ra02VO
   	 * @return List<Ra02VO>
   	 * @throws Exception
   	 * @retrun List<Ra02VO>
   	 */
   	@RequestMapping(value="ra/vrtlReqModify.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int vrtlReqModify(HttpServletRequest request, @RequestBody Ra02VO ra02VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(ra02VO);
   		return ra02Service.vrtlReqModify(egovMap);
   	}

	/**
   	 * 의뢰번호 업데이트
   	 *
   	 * @param Ra02VO
   	 * @return List<Ra02VO>
   	 * @throws Exception
   	 * @retrun List<Ra02VO>
   	 */
   	@RequestMapping(value="ra/reqNoSave.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int reqNoSave(HttpServletRequest request, @RequestBody Ra02VO ra02VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(ra02VO);
   		return ra02Service.reqNoSave(egovMap);
   	}

	/**
   	 * 의뢰정보 삭제
   	 *
   	 * @param Ra02VO
   	 * @return List<Ra02VO>
   	 * @throws Exception
   	 * @retrun List<Ra02VO>
   	 */
   	@RequestMapping(value="ra/vrtlReqDelete.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int vrtlReqDelete(HttpServletRequest request, @RequestBody Ra02VO ra02VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(ra02VO);
   		return ra02Service.vrtlReqDelete(egovMap);
   	}

    /**
   	 * 가접수 조회
   	 *
   	 * @param Ra02VO
   	 * @return List<Ra02VO>
   	 * @throws Exception
   	 * @retrun List<Ra02VO>
   	*/
   	@RequestMapping("ra/avVrtlReqSelect.hdwp")
   	@ResponseBody
   	public List<Ra02VO> selectFarmFishList(HttpServletRequest request, Ra02VO Ra02VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(Ra02VO);
   		System.out.println(egovMap);
   		return ra02Service.avVrtlReqSelect(egovMap);
   	}

   	/**
   	 * 시료 조회
   	 *
   	 * @param Ra02VO
   	 * @return List<Ra02VO>
   	 * @throws Exception
   	 * @retrun List<Ra02VO>
   	*/
   	@RequestMapping(value="ra/sampleGridList.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public List<Ra02VO> sampleGridList(HttpServletRequest request, @RequestBody Ra02VO Ra02VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(Ra02VO);
   		System.out.println(egovMap);
   		return ra02Service.sampleGridList(egovMap);
   	}


	@RequestMapping("ra/fileUpload.hdwp")
	@ResponseBody
	public EgovFormBasedFileVO fileUpload(MultipartHttpServletRequest request, Model model, @RequestParam HashMap<String, Object> param) {
		EgovFormBasedFileVO fileVo = new EgovFormBasedFileVO();
		try {
			fileVo = cm02Service.fileUpload(request, param);

		} catch (Exception e) {
			System.out.println(e.getMessage());
			e.printStackTrace();
		}

		return fileVo;
	}

	/**
	 * 파일관리 다운로드
	 *
	 * @throws Exception
	 */
	@RequestMapping("ra/downLoadFile.hdwp")
	public void fileDownLoad(HttpServletRequest request, HttpServletResponse response, Model model, EgovFormBasedFileVO fileVO) throws Exception{
		if(fileVO != null){
			String stordFilePath = EgovProperties.getProperty("Globals.fileStorePath");
			String fileFullPath = "";
			if(fileVO.getFileMask() != null){
				fileFullPath= stordFilePath+fileVO.getFileMask();
			}else{

				EgovMap map = CommonUtil.voToEgovMap(fileVO);
				EgovFormBasedFileVO serverFile = cm02Service.selectFile(map);
				fileFullPath = (stordFilePath+serverFile.getFileMask());
				fileVO.setFileNm(serverFile.getFileNm());
			}
			File uFile = new File(EgovWebUtil.filePathBlackList(fileFullPath));
			boolean fileCheck = true;
			if (!uFile.exists()) {
				fileCheck = false;
			}

			if (!uFile.isFile()) {
				fileCheck = false;
			}

			long fSize = uFile.length();
			String mimetype = "application/octet-stream";
			response.setContentType(mimetype);

			if(fileCheck && fSize > 0){
				setDisposition(fileVO.getFileNm(), request, response);
				BufferedInputStream in = null;
				BufferedOutputStream out = null;

				try {
					in = new BufferedInputStream(new FileInputStream(uFile));
					out = new BufferedOutputStream(response.getOutputStream());

					FileCopyUtils.copy(in, out);
					out.flush();
				} catch (IOException ex) {
					// 다음 Exception 무시 처리
					// Connection reset by peer: socket write error
					EgovBasicLogger.ignore("IO Exception", ex);
				} finally {
					EgovResourceCloseHelper.close(in, out);
				}

			}else{
				setDisposition("empty.txt", request, response);
			}

		}
	}
	/**
	 * Disposition 지정하기.
	 *
	 * @param filename
	 * @param request
	 * @param response
	 * @throws Exception
	 */
	private void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response) throws Exception {
		String browser = getBrowser(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;

		if (browser.equals("MSIE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Trident")) { // IE11 문자열 깨짐 방지
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Chrome")) {
			StringBuffer sb = new StringBuffer();
			for (int i = 0; i < filename.length(); i++) {
				char c = filename.charAt(i);
				if (c > '~') {
					sb.append(URLEncoder.encode("" + c, "UTF-8"));
				} else {
					sb.append(c);
				}
			}
			encodedFilename = sb.toString();
		} else {
			throw new IOException("Not supported browser");
		}
		response.setHeader("Content-Disposition", dispositionPrefix + encodedFilename);

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}

	/**
	 * 브라우저 구분 얻기.
	 *
	 * @param request
	 * @return
	 */
	private String getBrowser(HttpServletRequest request) {
		String header = request.getHeader("User-Agent");
		if (header.indexOf("MSIE") > -1) {
			return "MSIE";
		} else if (header.indexOf("Trident") > -1) { // IE11 문자열 깨짐 방지
			return "Trident";
		} else if (header.indexOf("Chrome") > -1) {
			return "Chrome";
		} else if (header.indexOf("Opera") > -1) {
			return "Opera";
		}
		return "Firefox";
	}
}
