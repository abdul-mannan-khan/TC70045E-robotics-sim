# Refresh a published drone or CARLA image with the current course files and start-up tools, without rebuilding the
# simulators (a full rebuild takes hours; this adds one small layer). Build from the REPOSITORY ROOT:
#
#   docker build -f docker/refresh.Dockerfile --build-arg IMAGE=abdulmannan617/tc70045e-drone:latest -t abdulmannan617/tc70045e-drone:<date> .
#   docker build -f docker/refresh.Dockerfile --build-arg IMAGE=abdulmannan617/tc70045e-carla:latest -t abdulmannan617/tc70045e-carla:<date> .
ARG IMAGE
FROM ${IMAGE}

# The course code: replace the copy from the image's first build (it still held the old Weeks 9 and 11).
RUN rm -rf /home/ubuntu/labs /opt/tc70045e/labs_release
COPY --chown=1000:1000 . /home/ubuntu/labs
# The release copy lets update-labs tell the student's own edits from course changes (as in the mobile-robot image).
COPY . /opt/tc70045e/labs_release
RUN install -m 755 /opt/tc70045e/labs_release/docker/update-labs /usr/local/bin/update-labs \
 && cp /opt/tc70045e/labs_release/docker/IMAGE_VERSION /opt/tc70045e/IMAGE_VERSION \
 && if [ -e /usr/local/bin/drone-sim ]; then install -m 755 /opt/tc70045e/labs_release/docker/drone/drone-sim /usr/local/bin/drone-sim; fi \
 && if [ -e /usr/local/bin/carla-sim ]; then install -m 755 /opt/tc70045e/labs_release/docker/carla/carla-sim /usr/local/bin/carla-sim; fi \
 && if [ -d /opt/tc70045e/airsim_settings ]; then cp /opt/tc70045e/labs_release/docker/drone/settings/*.json /opt/tc70045e/airsim_settings/; fi
