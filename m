Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752582;
	b=KuYSwSGLgMj++hEJSYBC1E4WBzNncASnD7EqrUR4qaCnU6STQ0NT/6vnho3P1GZBBoKU
	 fhHpT12z1wJCR8QoTGBn13reUHUC8NwSfUlF1BRA3Av6yTWmb+2JZaZiKPHC6amE6YbFK
	 XvcKFlfsOEksby6oKoIlYGjMXemH6gfrcMQdSc8RcQzYdGFbmpoT55EcZnq17wkN2HuwG
	 BObA+UuB0YHD9WRLFH1g639gGjuF7+/wmoM747hlbfBq/ablcNzqqI9FFM7gYxlAgdlAZ
	 axey6F9o3p9h2TgL1iObjEive74ZqPYPaD8jNvSw5dRZTv6YMnN4joCame44lnmldag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=op41ULwUdfZyAN6AaOnObv269Vn22WO2cR6ZQLUuujs=;
	b=C5V6JMpoZJm0cFsyIx3tvIcKDbLt3NC1tanrNDq+ACgVMNnTS4gmagXCp0whTx/ecSx7
	 4/Xq8O9EUH2lpw7PpWhxjDqjKbCP70UDxLsW/bHEM6r0r9Gvw9HCV23mHFzhKyBn9rEr8
	 D9uhyNfXNP/OmSUPQZzU8roqQpg71MDvFILv+W8Ct6FWrTIOC7CrAAREtyO6ysCskIzUW
	 IghE9B5dmia8AE2DD/6gwBGbf7ItScfPyPr4Fd5pwL+1g0AEnGiIuH0yQ9edrSzuC6g3n
	 sBjw1Ru1wL//Jh4249/ReOIqUywrVD0cozbHipRWpr0E3w8YCIfIsvOMWCnYOABHXNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQ5A9qyq;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229F8606A32D
	for <io-uring@vger.kernel.org>; Tue,  8 Dec 2026 17:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQ5A9qyq
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8629fc8ad64so65324a34.1
        for <io-uring@vger.kernel.org>; Tue, 08 Dec 2026 09:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752581; x=1797357381; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=op41ULwUdfZyAN6AaOnObv269Vn22WO2cR6ZQLUuujs=;
        b=eQ5A9qyqCVXQONg1UtcWKh8dretOgs26Xt+27zmikEQQeTJFq1hTMeUeBrhlSitYeU
         yAWNWOJKMqDAxFlSh85ZsCUqk3gdFw8/N5Qupi+SBsFCbzckNuOOLyMrn2d/40N0dn/S
         FxiVNI5qC1UDGz9+dihZBkLAnSPuM5NTBLeuhdntM+KuDj1gh/K/c43gK0mL/jD4wQd2
         S4xU0IYporjCKdXr1rRB0XCLoLETkBcNUomQaE1379fiJAppMb3oW41og8a4DLCoOwC5
         Wl8nc6HVJBLScp7VXg9tHuE25rn9PjpZl1irsdnD8fBISGHBFaKhuo33ZRoOtOZRqqFP
         9D+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752581; x=1797357381;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=op41ULwUdfZyAN6AaOnObv269Vn22WO2cR6ZQLUuujs=;
        b=YzAFKvwMcvxmBZNDrzrfWTc9ubdZDiNmTrwNdrRd8cvuwFM+bSTIyZme2R0SwURwXZ
         kgqQzNiVLxdUcAjSzhFOGSG5n8nCrbu8K6KBOa1zY3lGP5QClsNDxYLjiI9lRQGSaZL/
         bl8qxxbcsjKSc2WWeaLsOrT7qR0PV8h/D/Ld7AgnTw2ur+gZ1RgZRwQ4Uo9caicaaUg0
         0lOcT0xTwysnfmEK2Uky5y90qiPVOMnHFWrCIWMfhOPf5LL5ofYNCpe6hPnXuRGaUlCl
         cbYy07mjPa+FBP62fIiMzVdKpRHyLKujH8xwuDvrV35g+bh620o60lzcZxq+IpuSzCzJ
         2WGw==
X-Forwarded-Encrypted: i=1; AL+hErHofbNM6ovrpP3yihP0mEUKF4hqZsw86QTamMTekERHH6aPtqKkorRF7oDcWGO+GlOR6X2EYUKl/g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+SVMELFUHOI09St6mJF/PJ2gX2VHdLFZvG1ZU35WMxq+l/6uou
	XboOJo5xSIgR+JzyUM6Il3vRdb7XoQZo8GbTJNsD4un+S1+Y+/NJgp54
X-Gm-Gg: AZFdTZdDb6GybztbeRxSRQFRqVseFKn654/EHoPts2aWQPNqVY3f0lqY2tx7EryXxIc
	Dm0HZjRVzK+dKAgEbrVodQ+qlFzQbJupTQ3r4IkNnxuvK3CMnSgXsuNF/so2MuSaiAMTaN6TWUr
	zjQOHRnyUbtSO92gcfn98P2a5w3UYyq6hQijwx5X92SebK8foc5fYw9ob1MAb6RJprV/zuLK+fR
	BNOJ2/Ekv/GWjv1Y/W+6T516vZzYpYd9r+LcNQfB+Pj05J4cIREJRiMIus8yXxPYgd5GsJvbfUn
	W3PSKXDjYVWvPYQyURg8Bm1o03i8dfbu28KD4N/Gj7H4Xvwwv7Dw+RZfVygFWsZ7I4K66dqOL3m
	ALMmjPVmvG9koglGsEgKjGVq1OLwCbTso/GDROQAa1Ifu6LxAO+nNST4k68MHwFa/Hk0WqVHdj/
	zQ2gBOO7JQPjsobZkioSlbqSBeypjHjhWMLPBZsn3hxLfyTz4lJZP6zI8M59PlWwt51GqkpBi00
	95zFfYR+DYBsgt3JHfQ/s31RoAU1ne1/BHZu1ZacstNFLbeKW8Dl7atdczbyo6bQMicW7ZztTp9
	G8vNKeSqNpmgvEw0OMivwv3pSkdNQk02Iz7KkoTw/4IEw+V2iQqLKVRt5iCkKLM0jIgJSfTaidr
	kuqa5pxour9Gv2CWFMbOgOiKfLuf0MeeezriIsmYIELFXmBOBfnlZqqLbZRgHlDhTVfHs3FZHhs
	tnqn1MWCoYNU2Zx9rBFKvb8r2MynaVpjPcmT2PVQz2jLdorLULJ3CZPi0sOnct7A4wULdKLeKcO
	al8
X-Received: by 2002:a05:6830:4ac3:b0:829:9992:20f0 with SMTP id 46e09a7af769-8643c4abffcmr49474a34.28.1796752581079;
        Tue, 08 Dec 2026 09:56:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 0/7] serial: add atomic framed transmit with 8250 DMA and
 io_uring
Date: Tue, 08 Dec 2026 10:56:06 -0700
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqFMAxA0a1Ixi9gI2hxK/IGtUaN+KOtIoh7t
 +rwDO49wbMT9lAmJzjexcsyR6hfArY3c8coTTRQSnmqSaHf6kkCPpkZsXVm4gbDgbtCzTqriQp
 SNoc4WB23crzz6v851gPb8Bzhum63qugufgAAAA==
X-Change-ID: 20260821-submit-serial-framed-tx-v1-8e83b22721c6
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Some UART protocols use idle time as an in-band frame delimiter. They need
each frame to remain contiguous on the wire, with each guard interval
beginning only after the transmitter becomes physically empty.

Existing interfaces cannot express that operation. write() boundaries are
lost below the TTY layer, tcdrain() does not reserve the port through the
following delay, and N_HDLC packets may still be split into partial driver
writes and scheduler-dependent FIFO refills. A 2008 discussion considered
a global inter-character delay instead [0].

This series adds a transmit-only interface for an ordered array of opaque
frames. TIOCGSERMSGCAPS reports port limits, and TIOCSERWRITEMSG submits a
message either as an ioctl or as the cmd_op of an IORING_OP_URING_CMD.
Each frame has a post-TEMT guard and an optional minimum start-to-boundary
interval.

Serial core copies and validates the fixed header before queueing. Once
the request reaches the head of the TTY writer queue, it copies and
validates every descriptor and payload before taking ownership of the
UART. It serializes against ordinary writers and termios changes, drains
existing output to TEMT, and defers normal output and priority
characters. Progress is reported only at safe frame boundaries. If
physical completion cannot be established, output remains blocked until
the port is closed and reopened.

The io_uring command applies TOSTOP job control on its nonblocking issue,
then runs the ioctl path from an io-wq worker. Cancellation and ring
teardown interrupt the worker as a signal would: the message stops before
its next frame and reports its progress, and a frame which has started
always reaches its boundary first.

Drivers opt in with a write_frame() operation that commits one complete
frame without a scheduler-dependent refill. Optional callbacks bracket
standard Linux RS-485 direction handling.

The 8250 implementation provides a FIFO-sized PIO path and a DMA path. DMA
uses a dedicated coherent buffer and one descriptor for the complete frame;
its completion callback cannot consume or restart ordinary TTY output. The
runtime frame limit grows to the smaller of UART_XMIT_SIZE and the DMA
segment limit. Ordinary TX DMA drains before framed ownership and resumes
afterward, while RX DMA remains active. Standard DesignWare ports opt in
when their FIFO and THRE/TEMT behavior are known.

The initial interface requires N_TTY and rejects console use, ISO 7816,
software flow control, RTS/CTS flow control, and RS-485 address-bit mode.
Standard Linux RS-485 is available only when the driver advertises
support. For Modbus RTU, userspace supplies one complete ADU, including
its CRC, as a frame and requests at least t3.5 as the guard; receive
framing, response timeouts, and retries remain in userspace.

[0] https://lore.kernel.org/linux-serial/200802181336.26328.rgetz@blackfin.uclinux.org/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
James Hilliard (7):
      uapi: serial: define framed transmit message ioctls
      serial: core: add atomic framed transmit execution
      serial: 8250: implement contiguous framed transmit
      serial: 8250_dw: enable framed transmit on standard ports
      serial: 8250: transmit complete frames with DMA
      tty: forward io_uring commands to drivers
      serial: core: submit framed messages with io_uring

 arch/alpha/include/uapi/asm/ioctls.h   |   2 +
 arch/mips/include/uapi/asm/ioctls.h    |   2 +
 arch/parisc/include/uapi/asm/ioctls.h  |   2 +
 arch/powerpc/include/uapi/asm/ioctls.h |   2 +
 arch/sh/include/uapi/asm/ioctls.h      |   2 +
 arch/sparc/include/uapi/asm/ioctls.h   |   2 +
 arch/xtensa/include/uapi/asm/ioctls.h  |   2 +
 drivers/tty/serial/8250/8250.h         |  13 +
 drivers/tty/serial/8250/8250_core.c    |   1 +
 drivers/tty/serial/8250/8250_dma.c     |  95 ++++-
 drivers/tty/serial/8250/8250_dw.c      |  11 +
 drivers/tty/serial/8250/8250_port.c    |  98 +++++
 drivers/tty/serial/serial_core.c       | 630 ++++++++++++++++++++++++++++++++-
 drivers/tty/tty.h                      |   3 -
 drivers/tty/tty_io.c                   |  36 ++
 include/linux/serial_core.h            |  46 +++
 include/linux/tty.h                    |   3 +
 include/linux/tty_driver.h             |  13 +
 include/uapi/asm-generic/ioctls.h      |   2 +
 include/uapi/linux/serial.h            |  49 +++
 20 files changed, 1001 insertions(+), 13 deletions(-)
---
base-commit: db526cdf196e184b39089ac5e7418d2bcf2e7868
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20260821-submit-serial-framed-tx-v1-8e83b22721c6

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

